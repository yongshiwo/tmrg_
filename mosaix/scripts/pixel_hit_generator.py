""" Generate stimuli for pixel matrix model physics data test  """
import math
import random
import sys
import numpy as np

# pylint: disable=consider-using-with, unused-variable, R0801

# Files name
if len(sys.argv) != 3:
    PIXEL_HITS_FILE = "pixel_hit.txt"
    STROBE_RATE_LEVEL = "high"
else:
    PIXEL_HITS_FILE = sys.argv[1]
    STROBE_RATE_LEVEL = sys.argv[2]

#### Settings
# [ int( 10e5), int( 5e5), int( 3.3e5), int( 2e5), int( 1e5)] # in s, strobe frequencies supported
STROBE_RATE = {
    "high": 1e5,  # strobe frequency (Hz), equivalent to 10 us integration period to force the test
    "medium": 5e5,  # value for 2 us
    "low": 10e5,  # value of 1 us
}

STROBE_LENGTH = 1.0 / STROBE_RATE[STROBE_RATE_LEVEL]  # in s
NSTROBES = 1e2

#### Parameters of LHC:

## Beam parameters
CINTERACTION_RATE = 100e3  # 100 kHz
CTOTAL_BUNCHES = 3564
CINTERACTING_BUNCHES = 1088
CBUNCH_DISTANCE = 50e-9  # 50ns

# Simplified physics model (only for L0 @ 18mm as this is most challenging)
# derived from numbers in:
# https://indico.cern.ch/event/1239383/contributions/5281416/attachments/2597686/4484654/hitDensityRLoad.pdf
#   0     1   2     3   4   5    6    7    8    9   10  11   12  13
# distance from the center of the layer in the beam dimensions

cParticleDensityPbPbCent = [
    112,
    102,
    82,
    66,
    54,
    45,
    39,
    35,
    31,
    28,
    26,
    24,
    22,
    20.0,
]  # /cm^2, 0-1% centrality
cParticleDensityQED = [
    14,
    13.5,
    12,
    10.5,
    9,
    8,
    7.1,
    6.6,
    6.1,
    5.7,
    5.4,
    5,
    4.7,
    4,
]  # /cm^2, for 10 us integration time @ 50 kHz average interaction rage
# 0-1, 5-10, 10-15, 15-20, 20-25, 25-30, 30-35, 35-40, 40-45, 45-50,
# 50-55, 55-60, 60-65, 65-70, 70-75, 75-80, 80-85, 85-90, 90-95, 95-100
cParticleDensityPbPbMid = [
    112,
    83,
    68,
    57,
    47,
    39,
    31,
    25,
    20,
    15,
    12,
    9,
    7,
    5,
    3,
    2,
    1.5,
    0.8,
    0.5,
    0.1,
]  # /cm^2
cParticleDensityPbPbMidRelative = [
    h / cParticleDensityPbPbMid[0] for h in cParticleDensityPbPbMid
]  #  event multiplicity of the centrality classes relative to 0-1% (most central)


def bunch_interaction_probability_calc(
    interaction_rate: float,
    interacting_bunches: int,
    total_bunches: int,
    bunch_distance: float,
):
    """Calculating the probability to have an interaction inside a bunch
    Assuming a flat probability derived from an average interaction rate"""
    nominal_bunch_distance = 25e-9
    bunch_rate = 1.0 / bunch_distance
    bunch_fraction = (
        float(interacting_bunches)
        / float(total_bunches)
        * bunch_distance
        / nominal_bunch_distance
    )
    return interaction_rate / (bunch_rate * bunch_fraction)


def strobe_interaction_probability(
    strobe_length: float, bunch_distance: float, bunch_interaction_probability: float
):
    """Probability to an interaciton inside a strobe
    Assuming all bunches in a strobe to be populated"""
    nstrobe_interaction_probability = (
        strobe_length / bunch_distance * bunch_interaction_probability
    )
    return nstrobe_interaction_probability


#### Parameters of MOSAIX

REGIONS_STUDIED = 4
CPOWER_UNIT_LENGTH_Z = 3.531e-3 + (0.24e-3 / 6)
X_LENGTH = 3.531e-3 / REGIONS_STUDIED
Y_LENGTH = 9.782e-3 - 0.18e-3 - 0.52e-3
CREGIONS_AREA = X_LENGTH * Y_LENGTH

HITS_PER_PARTICLE = 3.12
Z_SELECTED = (
    3  # z selected 3 for pointing to the worst case regions in terms of hit density
)


#### Setup hits simulation
rng = np.random.default_rng(0)
nbunch_interaction_probability = bunch_interaction_probability_calc(
    interaction_rate=CINTERACTION_RATE,
    interacting_bunches=CINTERACTING_BUNCHES,
    total_bunches=CTOTAL_BUNCHES,
    bunch_distance=CBUNCH_DISTANCE,
)
meanStrobeInteractionProbability = strobe_interaction_probability(
    strobe_length=STROBE_LENGTH,
    bunch_distance=CBUNCH_DISTANCE,
    bunch_interaction_probability=nbunch_interaction_probability,
)

dataParticlePhysics = np.zeros(int(NSTROBES))

InteractionRate10us = strobe_interaction_probability(
    strobe_length=(1.0 / int(1e5)),
    bunch_distance=CBUNCH_DISTANCE,
    bunch_interaction_probability=nbunch_interaction_probability,
)


#### Define event genetor
def generate_event():
    """Generate hits corresponding for n regions
    for each event"""

    particles = np.zeros(int(REGIONS_STUDIED))
    pileup = rng.poisson(meanStrobeInteractionProbability)
    f.write(str(int(pileup)) + "\n")
    particle_mean_region = (
        (InteractionRate10us * 2)
        * cParticleDensityQED[Z_SELECTED]
        * STROBE_LENGTH
        / 10e-6
        * CREGIONS_AREA
        * 100
        * 100
    )

    for region_i in range(REGIONS_STUDIED - 1, 0, -1):
        particles[region_i] += rng.poisson(particle_mean_region)

    for subevent in range(pileup):
        cent = cParticleDensityPbPbMidRelative[
            rng.integers(low=0, high=len(cParticleDensityPbPbMidRelative))
        ]
        particle_mean_region = (
            cParticleDensityPbPbCent[Z_SELECTED] * cent * CREGIONS_AREA * 100 * 100
        )

        for region_i in range(REGIONS_STUDIED - 1, 0, -1):
            particles[region_i] += rng.poisson(particle_mean_region)

    for region_i in range(REGIONS_STUDIED - 1, 0, -1):
        f.write(
            str(
                int(
                    math.floor(
                        (particles[region_i] * HITS_PER_PARTICLE) + random.random()
                    )
                )
            )
            + "\n"
        )


#### write in file the randomly generator pixel hits

f = open(PIXEL_HITS_FILE, "w", encoding="ascii")

for iStrobe in range(int(NSTROBES)):
    generate_event()

for region in range(REGIONS_STUDIED + 1):
    f.write("0" + "\n")

f.close()
