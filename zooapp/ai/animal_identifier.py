import torch
from PIL import Image
from torchvision.models import resnet50, ResNet50_Weights


# ============================================================
# 1. LOAD PRETRAINED RESNET50 MODEL
# ============================================================

weights = ResNet50_Weights.DEFAULT
model = resnet50(weights=weights)
model.eval()

# ============================================================
# 2. IMAGE PREPROCESSING
# ============================================================

preprocess = weights.transforms()

# ============================================================
# 3. IMAGENET CLASS NAMES
# ============================================================

categories = weights.meta["categories"]


# ============================================================
# 4. ZOO ANIMALS AND BIRDS WHITELIST
# ============================================================

ANIMAL_CLASSES = {
    # BIG CATS
    "tiger", "lion", "leopard", "snow leopard", "jaguar", "cheetah", 
    "lynx", "cougar", "tabby", "tiger cat", "Egyptian cat", "Persian cat", 
    "Siamese cat", "ocelot",
    
    # DOGS / WILD CANINES
    "wolf", "timber wolf", "white wolf", "red wolf", "coyote", "dingo", 
    "dhole", "African hunting dog", "hyena",
    
    # BEARS
    "brown bear", "American black bear", "ice bear", "sloth bear", "polar bear",
    
    # ELEPHANT
    "African elephant", "tusker", "Indian elephant",
    
    # PRIMATES
    "orangutan", "gorilla", "chimpanzee", "gibbon", "siamang", "marmoset", 
    "capuchin", "howler monkey", "titi", "spider monkey", "squirrel monkey", 
    "Madagascar cat", "proboscis monkey",
    
    # ZEBRA / HORSE / CAMEL
    "zebra", "Arabian camel", "sorrel", "hog", "ox", "water buffalo", "bison",
    
    # DEER
    "red deer", "impala", "gazelle",
    
    # GIRAFFE
    "giraffe",
    
    # RHINOCEROS
    "white rhinoceros", "Indian rhinoceros",
    
    # HIPPOPOTAMUS
    "hippopotamus",
    
    # PIG / WILD BOAR
    "wild boar", "warthog",
    
    # KANGAROO / MARSUPIALS
    "wallaby", "koala", "kangaroo",
    
    # REPTILES
    "crocodile", "alligator", "American alligator", "boa constrictor", "python", 
    "Indian cobra", "king snake", "garter snake", "green snake", "vine snake", 
    "night snake", "horned viper", "diamondback", "sidewinder", "frilled lizard", 
    "agama", "chameleon", "Komodo dragon", "green iguana", "African chameleon", 
    "American chameleon", "whiptail", "Gila monster", "loggerhead", 
    "leatherback turtle", "mud turtle", "terrapin",
    
    # BIRDS
    "hen", "rooster", "ostrich", "brambling", "goldfinch", "house finch", "junco", 
    "indigo bunting", "American robin", "bulbul", "jay", "magpie", "chickadee", 
    "water ouzel", "kite", "bald eagle", "vulture", "great grey owl", 
    "European gallinule", "ptarmigan", "ruffed grouse", "prairie chicken", "peacock", 
    "quail", "partridge", "African grey", "macaw", "sulphur-crested cockatoo", 
    "lorikeet", "coucal", "bee eater", "hornbill", "hummingbird", "jacamar", "toucan", 
    "drake", "red-breasted merganser", "goose", "black swan", "white swan", "pelican", 
    "albatross", "grey whale", "king penguin", "little blue heron", "great blue heron", 
    "American egret", "bittern", "crane", "limpkin", "flamingo", "American coot", 
    "bustard", "ruddy turnstone", "dowitcher", "oystercatcher", "spoonbill", 
    "cassowary", "woodpecker", "kingfisher", "parrot", "cockatoo",
    
    # AQUATIC ANIMALS
    "great white shark", "tiger shark", "hammerhead", "electric ray", "stingray", 
    "goldfish", "tench", "lionfish", "pufferfish", "eel", "rock beauty", 
    "anemone fish", "sturgeon", "gar", "trout", "coho", "barracouta",
    
    # INSECTS
    "butterfly", "monarch", "cabbage butterfly", "sulphur butterfly", "lycaenid", 
    "admiral", "ringlet", "fritillary", "cicada", "mantis", "dragonfly", "damselfly", 
    "bee", "fly", "ant", "ladybug", "beetle", "grasshopper", "cricket",
    
    # AMPHIBIANS
    "tree frog", "bullfrog", "frog", "tailed frog", "European fire salamander", 
    "common newt", "eft",
    
    # OTHER ZOO ANIMALS
    "armadillo", "three-toed sloth", "starfish", "sea urchin", "sea cucumber", 
    "jellyfish", "snail", "slug", "hermit crab", "American lobster", "crayfish", 
    "spiny lobster", "Dungeness crab", "rock crab", "fiddler crab", "isopod",
}


# ============================================================
# 5. NORMALIZE CLASS NAME
# ============================================================

def normalize_name(name):
    """Normalize class name for comparison"""
    return name.lower().strip()


# ============================================================
# 6. CHECK IF CLASS IS AN ANIMAL
# ============================================================

def is_animal_class(class_name):
    """Check if predicted class is in our animal whitelist"""
    normalized = normalize_name(class_name)
    return normalized in ANIMAL_CLASSES


# ============================================================
# 7. IDENTIFY ANIMAL
# ============================================================

def identify_animal(image_file):
    """
    Identify zoo animals and birds from an image.
    
    Returns:
        dict: Contains animal name, confidence, predictions list, and is_animal flag.
              Non-animal objects (chair, flower, etc.) are rejected.
    """
    
    # Open and preprocess image
    image = Image.open(image_file).convert("RGB")
    input_tensor = preprocess(image)
    input_batch = input_tensor.unsqueeze(0)
    
    # Get AI predictions
    with torch.no_grad():
        output = model(input_batch)
    
    # Convert to probabilities
    probabilities = torch.nn.functional.softmax(output[0], dim=0)
    
    # Get all predictions sorted by confidence
    sorted_probabilities, sorted_class_ids = torch.sort(
        probabilities, 
        descending=True
    )
    
    # Collect animal predictions
    animal_predictions = []
    
    for probability, class_id in zip(sorted_probabilities, sorted_class_ids):
        class_name = categories[class_id.item()]
        
        # Only include if it's an animal
        if is_animal_class(class_name):
            animal_predictions.append({
                "animal": class_name,
                "confidence": float(probability.item() * 100)
            })
        
        # Keep top 5 animal predictions
        if len(animal_predictions) >= 5:
            break
    
    # No animal found - return not animal response
    if not animal_predictions:
        return {
            "animal": None,
            "confidence": 0.0,
            "predictions": [],
            "is_animal": False
        }
    
    # Animal found - return best prediction with alternatives
    best_prediction = animal_predictions[0]
    
    # Reject if confidence is too low (likely not a real animal)
    MIN_CONFIDENCE_THRESHOLD = 15.0  # Minimum 15% confidence
    
    if best_prediction["confidence"] < MIN_CONFIDENCE_THRESHOLD:
        return {
            "animal": None,
            "confidence": 0.0,
            "predictions": [],
            "is_animal": False
        }
    
    return {
        "animal": best_prediction["animal"],
        "confidence": best_prediction["confidence"],
        "predictions": animal_predictions,
        "is_animal": True
    }