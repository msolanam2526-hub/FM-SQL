use football_manager;

create user if not exists 'superadministrador'@'localhost' 
identified by 'superadministrador' password expire interval 30 day password history 2;
grant select, insert, update, delete on football_manager.* to 'superadministrador'@'localhost';

create user if not exists 'adminEquips'@'localhost' 
identified by 'adminEquips' password expire;
grant select, update on football_manager.equips to 'adminEquips'@'localhost';

create user if not exists 'adminLligues'@'localhost' 
identified by 'adminLiligues';

alter user 'adminLligues'@'localhost' with max_updates_per_hour 2;

create role if not exists 'periodista';

create user if not exists 'periodistaSport'@'localhost' identified by 'periodistaSport';

create user if not exists 'periodistaAS'@'localhost' identified by 'periodistaAS';

create user if not exists 'periodistaMundo'@'localhost' identified by 'periodistaMundo';
grant 'periodista' to 'periodistaSport'@'localhost', 'periodistaAS'@'localhost', 'periodistaMundo'@'localhost';

