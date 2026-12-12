-- ArtDefine_UnitMemberInfos
INSERT INTO ArtDefine_UnitMemberInfos (Type, Scale, Model, MaterialTypeTag, MaterialTypeSoundOverrideTag)
SELECT 'ART_DEF_UNIT_MEMBER_MESSIAH', Scale, 'messiah.fxsxml', MaterialTypeTag, MaterialTypeSoundOverrideTag
FROM ArtDefine_UnitMemberInfos WHERE Type = 'ART_DEF_UNIT_MEMBER_GREAT_PROPHET';

-- ArtDefine_UnitMemberCombats
INSERT INTO ArtDefine_UnitMemberCombats (UnitMemberType, EnableActions, HasRefaceAfterCombat)
SELECT 'ART_DEF_UNIT_MEMBER_MESSIAH', EnableActions, HasRefaceAfterCombat
FROM ArtDefine_UnitMemberCombats WHERE UnitMemberType = 'ART_DEF_UNIT_MEMBER_GREAT_PROPHET';

-- Transcend mission
INSERT INTO Missions
	(Type, Description, Help, DisabledHelp, OrderPriority, Visible, Time, Target, Build, Sound, EntityEventType, IconIndex, IconAtlas)
VALUES
	('MISSION_TRANSCEND', 'TXT_KEY_MISSION_TRANSCEND', 'TXT_KEY_MISSION_TRANSCEND_HELP', 'TXT_KEY_MISSION_TRANSCEND_HELP_DISABLED', 199, 1, 20, 0, 0, 0, 'ENTITY_EVENT_GREAT_EVENT', 0, 'NEW_CONTENT_MISSION_ATLAS');

-- Notifications
INSERT INTO Notifications
	(NotificationType)
VALUES
	('NOTIFICATION_MESSIAH_AVAILABLE'),
	('NOTIFICATION_MESSIAH_BORN');
