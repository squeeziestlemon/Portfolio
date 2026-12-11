

DROP TABLE IF EXISTS CardPowerCost;
DROP TABLE IF EXISTS CardDomains;
DROP TABLE IF EXISTS Cards;
DROP TABLE IF EXISTS Domains;
DROP TABLE IF EXISTS CardTypes;
DROP TABLE IF EXISTS Sets;

CREATE TABLE Sets (
    set_id int PRIMARY KEY,
    set_name VARCHAR(50),
    set_code CHAR(3) UNIQUE
);

CREATE TABLE CardTypes (
    type_id INT PRIMARY KEY,
    type_name VARCHAR(50) UNIQUE
);

CREATE TABLE Domains(
    domain_id INT PRIMARY KEY,
    domain_name VARCHAR(15) UNIQUE
);

CREATE TABLE Cards (
    card_id INT PRIMARY KEY,
    card_name VARCHAR(100),
    card_number CHAR(3),
    rarity VARCHAR(15),
    energy_cost INT,
    might INT,
    quantity_owned INT,
    set_id INT,
    type_id INT
);

CREATE TABLE CardDomains (
    card_id INT,
    domain_id INT,
    PRIMARY KEY (card_id, domain_id)
);

CREATE TABLE CardPowerCost (
    card_id INT PRIMARY KEY,
    power_amount INT,
    any_domain_power BOOLEAN
);

ALTER TABLE CardDomains ADD FOREIGN KEY (card_id) REFERENCES Cards(card_id);
ALTER TABLE CardDomains ADD FOREIGN KEY (domain_id) REFERENCES Domains(domain_id);
ALTER TABLE Cards ADD FOREIGN KEY (set_id) REFERENCES Sets(set_id);
ALTER TABLE Cards ADD FOREIGN KEY (type_id) REFERENCES CardTypes(type_id);
ALTER TABLE CardPowerCost ADD FOREIGN KEY (card_id) REFERENCES Cards(card_id);


INSERT INTO sets (set_id, set_name, set_code) VALUES (1, "Origins", "OGN");
INSERT INTO sets (set_id, set_name, set_code) VALUES (2, "Spiritforged", "SFD");
INSERT INTO sets (set_id, set_name, set_code) VALUES (3, "Unleashed", "UNL");
INSERT INTO sets (set_id, set_name, set_code) VALUES (4, "Vendetta", "VEN");
INSERT INTO sets (set_id, set_name, set_code) VALUES (5, "Radiance", "RAD");

INSERT INTO CardTypes (type_id, type_name) VALUES (1, "Unit");
INSERT INTO CardTypes (type_id, type_name) VALUES (2, "Spell");
INSERT INTO CardTypes (type_id, type_name) VALUES (3, "Gear");
INSERT INTO CardTypes (type_id, type_name) VALUES (4, "Legends");
INSERT INTO CardTypes (type_id, type_name) VALUES (5, "Battlefield");
INSERT INTO CardTypes (type_id, type_name) VALUES (6, "Rune");

INSERT INTO Domains (domain_id, domain_name) VALUES (1, "Fury");
INSERT INTO Domains (domain_id, domain_name) VALUES (2, "Calm");
INSERT INTO Domains (domain_id, domain_name) VALUES (3, "Mind");
INSERT INTO Domains (domain_id, domain_name) VALUES (4, "Body");
INSERT INTO Domains (domain_id, domain_name) VALUES (5, "Chaos");
INSERT INTO Domains (domain_id, domain_name) VALUES (6, "Order");

INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (1, "Ahri Inquisitive", "119", "Epic", 3, 3, 4, 1, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (2, "Charm", "043", "Common", 1, NULL, 7, 1, 2);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (3, "Mind Rune", "089", "Common", NULL, NULL, 133, 1, 6);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (4, "Bandle Tree", "268", "Uncommon", NULL, NULL, 12, 1, 5);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (5, "Daring poro", "210", "Common", 2, 2, 2, 1, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (6, "Bard Mercurial", "079", "Rare", 4, 4, 8, 2, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (7, "Frigid Touch", "066", "Common", 2, NULL, 10, 2, 2);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (8, "Long Sword", "022", "Rare", 2, NULL, 4, 2, 3);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (9, "Irelia Fervent", "057", "Epic", 5, 4, 3, 2, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (10, "Rumble Hotheaded", "026", "Rare", 4, 4, 6, 2, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (11, "Scuttle Crab", "053", "Rare", 2, 0, 14, 3, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (12, "Vex Apathetic", "150", "Epic", 4, 4, 6, 3, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (13, "Scorchclaw", "016", "Uncommon", 3, 3, 1, 3, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (14, "Baron Nashor", "147", "Epic", 10, 12, 3, 3, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (15, "Back off", "042", "Uncommon", 3, NULL, 23, 3, 2);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (16, "Hand Hammer", "027", "Common", 2, NULL, 14, 4, 3);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (17, "Endless Riches", "022", "Epic", 5, NULL, 4, 4, 3);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (18, "Mystic Vortex", "160", "Uncommon", NULL, NULL, 1, 4, 5);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (19, "Up from the deep", "100", "Common", 3, NULL, 30, 4, 2);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (20, "Renekton Brute", "092", "Showcase", 5, 4, 1, 4, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (21, "Ekko Revolutionary", "021", "Promo", 5, 4, 1, 5, 1);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (22, "Consult the Heavens", "025", "Common", 1, NULL, 16, 5, 2);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (23, "Ephemeral Ward", "039", "Rare", 4, NULL, 5, 5, 3);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (24, "Ziggs Hexplosive Expert", "169", "Showcase", NULL, NULL, 1, 5, 4);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (25, "Packed Amphithearer", "164", "Uncommon", NULL, NULL, 17, 5, 5);
INSERT INTO Cards (card_id, card_name, card_number, rarity, energy_cost, might, quantity_owned, set_id, type_id) VALUES (26, "Blade of the Exile", "150", "Epic", 3, NULL, 3, 5, 3);

INSERT INTO carddomains (card_id, domain_id) VALUES (1, 3);
INSERT INTO carddomains (card_id, domain_id) VALUES (2, 2);
INSERT INTO carddomains (card_id, domain_id) VALUES (3, 3);
INSERT INTO carddomains (card_id, domain_id) VALUES (5, 6);
INSERT INTO carddomains (card_id, domain_id) VALUES (6, 3);
INSERT INTO carddomains (card_id, domain_id) VALUES (7, 3);
INSERT INTO carddomains (card_id, domain_id) VALUES (8, 1);
INSERT INTO carddomains (card_id, domain_id) VALUES (9, 2);
INSERT INTO carddomains (card_id, domain_id) VALUES (10, 1);
INSERT INTO carddomains (card_id, domain_id) VALUES (11, 2);
INSERT INTO carddomains (card_id, domain_id) VALUES (12, 5);
INSERT INTO carddomains (card_id, domain_id) VALUES (13, 1);
INSERT INTO carddomains (card_id, domain_id) VALUES (14, 5);
INSERT INTO carddomains (card_id, domain_id) VALUES (15, 2);
INSERT INTO carddomains (card_id, domain_id) VALUES (16, 2);
INSERT INTO carddomains (card_id, domain_id) VALUES (17, 1);
INSERT INTO carddomains (card_id, domain_id) VALUES (19, 5);
INSERT INTO carddomains (card_id, domain_id) VALUES (20, 4);
INSERT INTO carddomains (card_id, domain_id) VALUES (21, 1);
INSERT INTO carddomains (card_id, domain_id) VALUES (22, 2);
INSERT INTO carddomains (card_id, domain_id) VALUES (23, 2);
INSERT INTO carddomains (card_id, domain_id) VALUES (24, 1);
INSERT INTO carddomains (card_id, domain_id) VALUES (24, 5);
INSERT INTO carddomains (card_id, domain_id) VALUES (26, 5);
INSERT INTO carddomains (card_id, domain_id) VALUES (26, 2);

INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (1, 1, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (2, 1, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (6, 1, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (8, 1, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (13, 1, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (14, 3, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (17, 1, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (21, 1, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (23, 2, 0);
INSERT INTO CardPowerCost (card_id, power_amount, any_domain_power) VALUES (26, 1, 1);
