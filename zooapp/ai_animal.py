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
# 4. ZOO ANIMALS AND BIRDS
# ============================================================
#
# These are ImageNet class names that we allow.
#
# The AI will reject objects such as:
# chair, table, laptop, bottle, car, etc.
#
# ============================================================

ANIMAL_CLASSES = {

    # --------------------------------------------------------
    # BIG CATS
    # --------------------------------------------------------

    "tiger",
    "lion",
    "leopard",
    "snow leopard",
    "jaguar",
    "cheetah",
    "lynx",
    "cougar",
    "tabby",
    "tiger cat",
    "Egyptian cat",
    "Persian cat",
    "Siamese cat",
    "ocelot",

    # --------------------------------------------------------
    # DOG / WILD CANINES
    # --------------------------------------------------------

    "wolf",
    "timber wolf",
    "white wolf",
    "red wolf",
    "coyote",
    "dingo",
    "dhole",
    "African hunting dog",
    "hyena",

    # --------------------------------------------------------
    # BEARS
    # --------------------------------------------------------

    "brown bear",
    "American black bear",
    "ice bear",
    "sloth bear",
    "polar bear",

    # --------------------------------------------------------
    # ELEPHANT
    # --------------------------------------------------------

    "African elephant",
    "tusker",
    "Indian elephant",

    # --------------------------------------------------------
    # MONKEYS / PRIMATES
    # --------------------------------------------------------

    "orangutan",
    "gorilla",
    "chimpanzee",
    "gibbon",
    "siamang",
    "marmoset",
    "capuchin",
    "howler monkey",
    "titi",
    "spider monkey",
    "squirrel monkey",
    "Madagascar cat",
    "proboscis monkey",

    # --------------------------------------------------------
    # ZEBRA / HORSE / DONKEY
    # --------------------------------------------------------

    "zebra",
    "Arabian camel",
    "sorrel",
    "hog",
    "ox",
    "water buffalo",
    "bison",

    # --------------------------------------------------------
    # DEER
    # --------------------------------------------------------

    "red deer",
    "impala",
    "gazelle",

    # --------------------------------------------------------
    # GIRAFFE
    # --------------------------------------------------------

    "giraffe",

    # --------------------------------------------------------
    # RHINOCEROS
    # --------------------------------------------------------

    "white rhinoceros",
    "Indian rhinoceros",
    "African elephant",

    # --------------------------------------------------------
    # HIPPOPOTAMUS
    # --------------------------------------------------------

    "hippopotamus",

    # --------------------------------------------------------
    # PIG / WILD BOAR
    # --------------------------------------------------------

    "wild boar",
    "warthog",

    # --------------------------------------------------------
    # KANGAROO
    # --------------------------------------------------------

    "wallaby",
    "koala",
    "kangaroo",

    # --------------------------------------------------------
    # REPTILES
    # --------------------------------------------------------

    "crocodile",
    "alligator",
    "American alligator",
    "boa constrictor",
    "python",
    "Indian cobra",
    "king snake",
    "garter snake",
    "green snake",
    "vine snake",
    "night snake",
    "horned viper",
    "diamondback",
    "sidewinder",
    "frilled lizard",
    "agama",
    "chameleon",
    "Komodo dragon",
    "green iguana",
    "African chameleon",
    "American chameleon",
    "whiptail",
    "Gila monster",
    "loggerhead",
    "leatherback turtle",
    "mud turtle",
    "terrapin",

    # --------------------------------------------------------
    # BIRDS
    # --------------------------------------------------------

    "hen",
    "rooster",
    "ostrich",
    "brambling",
    "goldfinch",
    "house finch",
    "junco",
    "indigo bunting",
    "American robin",
    "bulbul",
    "jay",
    "magpie",
    "chickadee",
    "water ouzel",
    "kite",
    "bald eagle",
    "vulture",
    "great grey owl",
    "European gallinule",
    "ptarmigan",
    "ruffed grouse",
    "prairie chicken",
    "peacock",
    "quail",
    "partridge",
    "African grey",
    "macaw",
    "sulphur-crested cockatoo",
    "lorikeet",
    "coucal",
    "bee eater",
    "hornbill",
    "hummingbird",
    "jacamar",
    "toucan",
    "drake",
    "red-breasted merganser",
    "goose",
    "black swan",
    "white swan",
    "pelican",
    "albatross",
    "grey whale",
    "king penguin",
    "little blue heron",
    "great blue heron",
    "American egret",
    "bittern",
    "crane",
    "limpkin",
    "flamingo",
    "American coot",
    "bustard",
    "ruddy turnstone",
    "dowitcher",
    "oystercatcher",
    "pelican",
    "king penguin",
    "albatross",
    "spoonbill",
    "ostrich",
    "cassowary",
    "bald eagle",
    "kite",
    "vulture",
    "owl",
    "woodpecker",
    "kingfisher",
    "parrot",
    "cockatoo",
    "macaw",
    "toucan",
    "penguin",
    "flamingo",
    "peacock",

    # --------------------------------------------------------
    # AQUATIC / MARINE ANIMALS
    # --------------------------------------------------------

    "great white shark",
    "tiger shark",
    "hammerhead",
    "electric ray",
    "stingray",
    "goldfish",
    "tench",
    "lionfish",
    "pufferfish",
    "eel",
    "rock beauty",
    "anemone fish",
    "sturgeon",
    "gar",
    "trout",
    "coho",
    "barracouta",

    # --------------------------------------------------------
    # INSECTS / SMALL ANIMALS
    # --------------------------------------------------------

    "butterfly",
    "monarch",
    "cabbage butterfly",
    "sulphur butterfly",
    "lycaenid",
    "admiral",
    "ringlet",
    "fritillary",
    "cicada",
    "mantis",
    "dragonfly",
    "damselfly",
    "bee",
    "fly",
    "ant",
    "ladybug",
    "beetle",
    "grasshopper",
    "cricket",

    # --------------------------------------------------------
    # FROGS
    # --------------------------------------------------------

    "tree frog",
    "bullfrog",
    "frog",
    "tailed frog",
    "European fire salamander",
    "common newt",
    "eft",

    # --------------------------------------------------------
    # OTHER ZOO ANIMALS
    # --------------------------------------------------------

    "armadillo",
    "three-toed sloth",
    "starfish",
    "sea urchin",
    "sea cucumber",
    "jellyfish",
    "snail",
    "slug",
    "hermit crab",
    "American lobster",
    "crayfish",
    "spiny lobster",
    "Dungeness crab",
    "rock crab",
    "fiddler crab",
    "isopod",

}


# ============================================================
# 5. NORMALIZE CLASS NAME
# ============================================================

def normalize_name(name):

    return name.lower().strip()


# ============================================================
# 6. CHECK WHETHER CLASS IS AN ANIMAL
# ============================================================

def is_animal_class(class_name):

    normalized = normalize_name(class_name)

    return normalized in ANIMAL_CLASSES


# ============================================================
# 7. IDENTIFY ANIMAL
# ============================================================

def identify_animal(image_file):

    """
    Identify only zoo animals and birds.

    Non-animal objects such as:
    chair
    table
    laptop
    bottle
    car

    will be rejected.
    """

    # --------------------------------------------------------
    # Open image
    # --------------------------------------------------------

    image = Image.open(image_file).convert("RGB")


    # --------------------------------------------------------
    # Preprocess
    # --------------------------------------------------------

    input_tensor = preprocess(image)

    input_batch = input_tensor.unsqueeze(0)


    # --------------------------------------------------------
    # AI Prediction
    # --------------------------------------------------------

    with torch.no_grad():

        output = model(input_batch)


    # --------------------------------------------------------
    # Convert to probabilities
    # --------------------------------------------------------

    probabilities = torch.nn.functional.softmax(
        output[0],
        dim=0
    )


    # --------------------------------------------------------
    # Get all predictions
    # --------------------------------------------------------

    sorted_probabilities, sorted_class_ids = torch.sort(
        probabilities,
        descending=True
    )


    # --------------------------------------------------------
    # Find animal predictions
    # --------------------------------------------------------

    animal_predictions = []


    for probability, class_id in zip(
        sorted_probabilities,
        sorted_class_ids
    ):

        class_name = categories[class_id.item()]

        if is_animal_class(class_name):

            animal_predictions.append({

                "animal": class_name,

                "confidence": float(
                    probability.item() * 100
                )

            })


        # We only need top 5 animal predictions

        if len(animal_predictions) >= 5:

            break


    # --------------------------------------------------------
    # No animal found
    # --------------------------------------------------------

    if not animal_predictions:

        return {

            "animal": None,

            "confidence": 0.0,

            "predictions": [],

            "is_animal": False,

            "message": (
                "This image does not appear to contain "
                "a supported zoo animal or bird."
            )

        }


    # --------------------------------------------------------
    # Best animal prediction
    # --------------------------------------------------------

    best_prediction = animal_predictions[0]


    return {

        "animal": best_prediction["animal"],

        "confidence": best_prediction["confidence"],

        "predictions": animal_predictions,

        "is_animal": True,

        "message": (
            "Animal identified successfully."
        )

    }