use football_manager;

create user if not exists 'superadministrador'@'localhost' 
identified by 'superadministrador' password expire interval 30 day password history 2;

create user if not exists 'adminEquips'@'localhost' 
identified by 'adminEquips' 