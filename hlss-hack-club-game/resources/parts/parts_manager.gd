extends Resource
class_name PartsManager

@export var name:String
@export_multiline() var description:String
@export var name_id:String ## Make this Unique. Don't let any other part have a similar ID.
@export var scene:PackedScene

@export_enum("SwordHandle", "SwordBlade", "GunHandle", "GunBody", "GunAcc") var type:String = "SwordHandle"
@export_enum("Null", "Scope", "Scilencer", "ExtraMag", "Explosive") var acc_type:String = "Scope"
