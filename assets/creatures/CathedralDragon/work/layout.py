"""Panel grid shared by sheet.py (render sizes) and compose.py (placement)."""
WIDTH = 4200
LABEL_H = 70

ROWS = [  # (row height, [(panel file, title), ...])
    (800, [("front", "FRONT VIEW"), ("left", "LEFT SIDE VIEW"), ("back", "BACK VIEW"),
           ("right", "RIGHT SIDE VIEW"), ("top", "TOP VIEW")]),
    (720, [("head_front", "HEAD FRONT"), ("head_side", "HEAD SIDE"), ("head_34", "HEAD 3/4"),
           ("horns", "HORNS & SPIKES"), ("neck", "NECK PLATES"), ("spine", "SPINE & TAIL SCALES")]),
    (720, [("cath_front", "CATHEDRAL FRONT"), ("cath_side", "CATHEDRAL SIDE"), ("cath_rear", "CATHEDRAL REAR"),
           ("cath_top", "CATHEDRAL TOP"), ("cath_34", "DOME & ARCHITECTURE"), ("chest", "CHEST ROSE WINDOW")]),
    (720, [("wing_out", "WING OUTER"), ("wing_in", "WING INNER"), ("wing_joint", "WING JOINT & ARCHES"),
           ("paw_front", "FRONT PAW"), ("paw_rear", "REAR LEG & PAW"), ("tail", "TAIL TIP")]),
    (1100, [("hero", "THREE-QUARTER VIEW"), ("parts", "SEPARATE MESH GROUPS")]),
]


TURNAROUND = {"front": 900, "left": 750, "back": 900, "right": 750, "top": 900}


def cell_size(row, name):
    height, items = row
    if name in TURNAROUND:
        return (TURNAROUND[name], height)
    if items[0][0] == "hero":
        return (1050, height)
    return (WIDTH // len(items), height)
