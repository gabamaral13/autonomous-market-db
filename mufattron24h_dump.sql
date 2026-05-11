CREATE DATABASE  IF NOT EXISTS `mufattron24h` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `mufattron24h`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: mufattron24h
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `cpf` char(11) NOT NULL,
  `nome_completo` varchar(60) NOT NULL,
  `data_nascimento` date DEFAULT NULL,
  `telefone` char(15) NOT NULL,
  `email` char(100) NOT NULL,
  PRIMARY KEY (`cpf`),
  UNIQUE KEY `cpf` (`cpf`),
  UNIQUE KEY `telefone` (`telefone`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES ('12345678901','João Silva Santos','1985-03-15','11987654321','joao.silva@email.com'),('12345678902','Maria Oliveira Costa','1990-07-22','21987654322','maria.oliveira@email.com'),('12345678903','Pedro Souza Lima','1988-11-10','41987654323','pedro.souza@email.com'),('12345678904','Ana Paula Ferreira','1992-05-18','47987654324','ana.paula@email.com'),('12345678905','Carlos Alberto Rocha','1987-09-25','51987654325','carlos.rocha@email.com'),('12345678906','Juliana Martins Alves','1995-01-30','61987654326','juliana.martins@email.com'),('12345678907','Roberto Carlos Dias','1983-12-08','71987654327','roberto.dias@email.com'),('12345678908','Fernanda Lima Santos','1991-04-14','81987654328','fernanda.lima@email.com'),('12345678909','Lucas Pereira Costa','1989-08-20','85987654329','lucas.pereira@email.com'),('12345678910','Camila Rodrigues Silva','1994-02-28','31987654330','camila.rodrigues@email.com'),('12345678911','Rafael Andrade Sousa','1986-06-12','27987654331','rafael.andrade@email.com'),('12345678912','Patrícia Gomes Oliveira','1993-10-05','48987654332','patricia.gomes@email.com'),('12345678913','Bruno Henrique Costa','1984-03-22','62987654333','bruno.henrique@email.com'),('12345678914','Amanda Cristina Lima','1996-07-16','65987654334','amanda.cristina@email.com'),('12345678915','Thiago Alves Santos','1990-11-28','67987654335','thiago.alves@email.com'),('12345678916','Vanessa Souza Rocha','1988-01-09','82987654336','vanessa.souza@email.com'),('12345678917','Diego Martins Ferreira','1992-05-03','83987654337','diego.martins@email.com'),('12345678918','Priscila Santos Costa','1987-09-19','84987654338','priscila.santos@email.com'),('12345678919','Gustavo Lima Oliveira','1991-12-11','86987654339','gustavo.lima@email.com'),('12345678920','Mariana Rocha Silva','1989-04-27','91987654340','mariana.rocha@email.com');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compra`
--

DROP TABLE IF EXISTS `compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compra` (
  `id_compra` int NOT NULL,
  `fk_item` int NOT NULL,
  `fk_id_pagamento` int NOT NULL,
  `fk_id_mercado` int NOT NULL,
  `preco_pago` decimal(6,2) NOT NULL,
  `data_compra` datetime NOT NULL,
  PRIMARY KEY (`id_compra`),
  UNIQUE KEY `id_compra` (`id_compra`),
  UNIQUE KEY `fk_id_pagamento` (`fk_id_pagamento`),
  KEY `fk_item` (`fk_item`),
  KEY `fk_id_mercado` (`fk_id_mercado`),
  CONSTRAINT `compra_ibfk_1` FOREIGN KEY (`fk_item`) REFERENCES `item_produto` (`item`),
  CONSTRAINT `compra_ibfk_2` FOREIGN KEY (`fk_id_pagamento`) REFERENCES `pagamento` (`id_pagamento`),
  CONSTRAINT `compra_ibfk_3` FOREIGN KEY (`fk_id_mercado`) REFERENCES `mercadinho` (`id_mercado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compra`
--

LOCK TABLES `compra` WRITE;
/*!40000 ALTER TABLE `compra` DISABLE KEYS */;
INSERT INTO `compra` VALUES (1,101,1,1,45.80,'2025-10-01 10:30:00'),(2,102,2,2,89.90,'2025-10-02 14:15:00'),(3,103,3,3,32.50,'2025-10-03 09:45:00'),(4,104,4,4,156.70,'2025-10-04 16:20:00'),(5,105,5,5,78.30,'2025-10-05 11:00:00'),(6,106,6,6,23.40,'2025-10-06 13:30:00'),(7,107,7,7,198.50,'2025-10-07 15:45:00'),(8,108,8,8,67.80,'2025-10-08 10:10:00'),(9,109,9,9,112.20,'2025-10-09 12:25:00'),(10,110,10,10,43.90,'2025-10-10 14:50:00'),(11,111,11,11,234.60,'2025-10-11 09:15:00'),(12,112,12,12,56.70,'2025-10-12 11:40:00'),(13,113,13,13,87.40,'2025-10-13 16:05:00'),(14,114,14,14,145.80,'2025-10-14 10:20:00'),(15,115,15,1,91.20,'2025-10-13 13:35:00'),(16,116,16,2,38.50,'2025-10-12 15:50:00'),(17,117,17,3,176.30,'2025-10-11 09:05:00'),(18,118,18,4,64.90,'2025-10-10 12:18:00'),(19,119,19,5,123.40,'2025-10-09 14:33:00'),(20,120,20,6,201.50,'2025-10-08 16:48:00');
/*!40000 ALTER TABLE `compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `condominio`
--

DROP TABLE IF EXISTS `condominio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `condominio` (
  `cnpj` char(14) NOT NULL,
  `ddd_regiao` char(2) NOT NULL,
  `endereco` varchar(100) NOT NULL,
  `nome` varchar(45) NOT NULL,
  PRIMARY KEY (`cnpj`),
  UNIQUE KEY `cnpj` (`cnpj`),
  UNIQUE KEY `endereco` (`endereco`),
  KEY `ddd_regiao` (`ddd_regiao`),
  CONSTRAINT `condominio_ibfk_1` FOREIGN KEY (`ddd_regiao`) REFERENCES `regiao` (`ddd`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `condominio`
--

LOCK TABLES `condominio` WRITE;
/*!40000 ALTER TABLE `condominio` DISABLE KEYS */;
INSERT INTO `condominio` VALUES ('12345678000101','11','Rua das Flores, 100 - São Paulo','Residencial Jardim'),('12345678000102','21','Av. Atlântica, 200 - Rio de Janeiro','Condomínio Mar Azul'),('12345678000103','41','Rua XV de Novembro, 300 - Curitiba','Edifício Central'),('12345678000104','47','Rua Joinville, 400 - Joinville','Condomínio Norte'),('12345678000105','51','Av. Ipiranga, 500 - Porto Alegre','Residencial Sul'),('12345678000106','61','SQN 201, 600 - Brasília','Condomínio Capital'),('12345678000107','71','Rua da Praia, 700 - Salvador','Residencial Bahia'),('12345678000108','81','Av. Boa Viagem, 800 - Recife','Condomínio Praia'),('12345678000109','85','Rua Beira Mar, 900 - Fortaleza','Edifício Ceará'),('12345678000110','31','Av. Afonso Pena, 1000 - BH','Residencial Minas'),('12345678000111','27','Praia do Canto, 1100 - Vitória','Condomínio Vitória'),('12345678000112','48','Av. Beira Mar Norte, 1200 - Floripa','Residencial Ilha'),('12345678000113','62','Av. Goiás, 1300 - Goiânia','Edifício Goiás'),('12345678000114','65','Av. CPA, 1400 - Cuiabá','Condomínio Pantanal'),('12345678000115','67','Av. Afonso Pena, 1500 - Campo Grande','Residencial MS'),('12345678000116','82','Av. da Paz, 1600 - Maceió','Condomínio Alagoas'),('12345678000117','83','Av. Epitácio Pessoa, 1700 - JP','Residencial Paraíba'),('12345678000118','84','Av. Eng. Roberto Freire, 1800 - Natal','Edifício RN'),('12345678000119','86','Av. Frei Serafim, 1900 - Teresina','Condomínio Piauí'),('12345678000120','91','Av. Presidente Vargas, 2000 - Belém','Residencial Pará');
/*!40000 ALTER TABLE `condominio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fornecedor`
--

DROP TABLE IF EXISTS `fornecedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedor` (
  `cnpj` char(14) NOT NULL,
  `nome` varchar(60) NOT NULL,
  `endereco` varchar(100) NOT NULL,
  `telefone` char(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  PRIMARY KEY (`cnpj`),
  UNIQUE KEY `cnpj` (`cnpj`),
  UNIQUE KEY `telefone` (`telefone`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fornecedor`
--

LOCK TABLES `fornecedor` WRITE;
/*!40000 ALTER TABLE `fornecedor` DISABLE KEYS */;
INSERT INTO `fornecedor` VALUES ('98765432000101','Distribuidora Alimentos Ltda','Rua Industrial, 100 - SP','1133334444','contato@alimentos.com.br'),('98765432000102','Bebidas Premium SA','Av. Comercial, 200 - RJ','2133334445','vendas@bebidaspremium.com.br'),('98765432000103','Laticínios Frescos Ltda','Rua Fazenda, 300 - PR','4133334446','contato@laticinios.com.br'),('98765432000104','Padaria Central Distribuidora','Av. Padeiros, 400 - SC','4733334447','vendas@padariacentral.com.br'),('98765432000105','Hortifruti Verde Vida','Estrada Rural, 500 - RS','5133334448','contato@verdevida.com.br'),('98765432000106','Carnes Nobres Ltda','Av. Frigorífico, 600 - DF','6133334449','vendas@carnesonobres.com.br'),('98765432000107','Doces e Confeitos BA','Rua Açúcar, 700 - BA','7133334450','contato@docesba.com.br'),('98765432000108','Produtos de Limpeza Total','Av. Higiene, 800 - PE','8133334451','vendas@limpezatotal.com.br'),('98765432000109','Cereais do Nordeste','Rua Grãos, 900 - CE','8533334452','contato@cereaisnordeste.com.br'),('98765432000110','Conservas Minas Gerais','Av. Conserva, 1000 - MG','3133334453','vendas@conservasmg.com.br'),('98765432000111','Frios e Embutidos ES','Rua Frios, 1100 - ES','2733334454','contato@frioses.com.br'),('98765432000112','Pescados do Sul','Av. Marítima, 1200 - SC','4833334455','vendas@pescadossul.com.br'),('98765432000113','Temperos Goiás','Rua Especiarias, 1300 - GO','6233334456','contato@temperosgo.com.br'),('98765432000114','Massas Artesanais MT','Av. Massas, 1400 - MT','6533334457','vendas@massasmt.com.br'),('98765432000115','Snacks e Petiscos MS','Rua Salgados, 1500 - MS','6733334458','contato@snacksms.com.br'),('98765432000116','Sucos Naturais AL','Av. Frutas, 1600 - AL','8233334459','vendas@sucosnal.com.br'),('98765432000117','Biscoitos Paraíba','Rua Doce, 1700 - PB','8333334460','contato@biscoitospb.com.br'),('98765432000118','Congelados RN','Av. Geleira, 1800 - RN','8433334461','vendas@congeladosrn.com.br'),('98765432000119','Enlatados Piauí','Rua Conserva, 1900 - PI','8633334462','contato@enlatadospi.com.br'),('98765432000120','Grãos Amazônia','Av. Floresta, 2000 - PA','9133334463','vendas@graosamaz.com.br');
/*!40000 ALTER TABLE `fornecedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_produto`
--

DROP TABLE IF EXISTS `item_produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_produto` (
  `item` int NOT NULL,
  `fk_id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  PRIMARY KEY (`item`),
  KEY `fk_id_produto` (`fk_id_produto`),
  CONSTRAINT `item_produto_ibfk_1` FOREIGN KEY (`fk_id_produto`) REFERENCES `produto` (`id_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_produto`
--

LOCK TABLES `item_produto` WRITE;
/*!40000 ALTER TABLE `item_produto` DISABLE KEYS */;
INSERT INTO `item_produto` VALUES (101,1,2),(102,3,3),(103,5,4),(104,7,1),(105,9,5),(106,11,2),(107,13,3),(108,15,2),(109,2,3),(110,4,6),(111,6,1),(112,8,2),(113,10,4),(114,12,3),(115,14,5),(116,16,1),(117,17,3),(118,18,2),(119,19,4),(120,20,5);
/*!40000 ALTER TABLE `item_produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mercadinho`
--

DROP TABLE IF EXISTS `mercadinho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mercadinho` (
  `id_mercado` int NOT NULL,
  `cnpj_condominio` char(14) NOT NULL,
  `estoque` int DEFAULT NULL,
  PRIMARY KEY (`id_mercado`),
  UNIQUE KEY `id_mercado` (`id_mercado`),
  UNIQUE KEY `cnpj_condominio` (`cnpj_condominio`),
  CONSTRAINT `mercadinho_ibfk_1` FOREIGN KEY (`cnpj_condominio`) REFERENCES `condominio` (`cnpj`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mercadinho`
--

LOCK TABLES `mercadinho` WRITE;
/*!40000 ALTER TABLE `mercadinho` DISABLE KEYS */;
INSERT INTO `mercadinho` VALUES (1,'12345678000101',500),(2,'12345678000102',450),(3,'12345678000103',600),(4,'12345678000104',400),(5,'12345678000105',550),(6,'12345678000106',480),(7,'12345678000107',520),(8,'12345678000108',590),(9,'12345678000109',430),(10,'12345678000110',510),(11,'12345678000111',470),(12,'12345678000112',540),(13,'12345678000113',490),(14,'12345678000114',560),(15,'12345678000115',440),(16,'12345678000116',530),(17,'12345678000117',460),(18,'12345678000118',580),(19,'12345678000119',420),(20,'12345678000120',570);
/*!40000 ALTER TABLE `mercadinho` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagamento`
--

DROP TABLE IF EXISTS `pagamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagamento` (
  `id_pagamento` int NOT NULL,
  `fk_id_transacao` int NOT NULL,
  `valor_total` decimal(6,2) NOT NULL,
  UNIQUE KEY `id_pagamento` (`id_pagamento`),
  UNIQUE KEY `fk_id_transacao` (`fk_id_transacao`),
  CONSTRAINT `pagamento_ibfk_1` FOREIGN KEY (`fk_id_transacao`) REFERENCES `transacao` (`id_transacao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagamento`
--

LOCK TABLES `pagamento` WRITE;
/*!40000 ALTER TABLE `pagamento` DISABLE KEYS */;
INSERT INTO `pagamento` VALUES (1,1,45.80),(2,2,89.90),(3,3,32.50),(4,4,156.70),(5,5,78.30),(6,6,23.40),(7,7,198.50),(8,8,67.80),(9,9,112.20),(10,10,43.90),(11,11,234.60),(12,12,56.70),(13,13,87.40),(14,14,145.80),(15,15,91.20),(16,16,38.50),(17,17,176.30),(18,18,64.90),(19,19,123.40),(20,20,201.50);
/*!40000 ALTER TABLE `pagamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto`
--

DROP TABLE IF EXISTS `produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto` (
  `id_produto` int NOT NULL,
  `cnpj_fornecedor` char(14) NOT NULL,
  `data_validade` date DEFAULT NULL,
  `preco` decimal(5,2) NOT NULL,
  `lote` int NOT NULL,
  `nome_produto` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id_produto`),
  UNIQUE KEY `id_produto` (`id_produto`),
  KEY `cnpj_fornecedor` (`cnpj_fornecedor`),
  CONSTRAINT `produto_ibfk_1` FOREIGN KEY (`cnpj_fornecedor`) REFERENCES `fornecedor` (`cnpj`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto`
--

LOCK TABLES `produto` WRITE;
/*!40000 ALTER TABLE `produto` DISABLE KEYS */;
INSERT INTO `produto` VALUES (1,'98765432000101','2025-12-31',15.90,1001,'Arroz Tipo 1 5kg'),(2,'98765432000101','2025-11-30',8.50,1002,'Feijão Preto 1kg'),(3,'98765432000102','2026-06-30',5.90,2001,'Refrigerante Cola 2L'),(4,'98765432000102','2026-08-15',3.50,2002,'Água Mineral 1.5L'),(5,'98765432000103','2025-10-25',6.90,3001,'Leite Integral 1L'),(6,'98765432000103','2025-10-20',12.90,3002,'Queijo Mussarela 500g'),(7,'98765432000104','2025-10-18',8.90,4001,'Pão Frances 1kg'),(8,'98765432000104','2025-10-20',15.90,4002,'Bolo de Chocolate'),(9,'98765432000105','2025-10-16',4.50,5001,'Tomate 1kg'),(10,'98765432000105','2025-10-17',3.90,5002,'Banana Prata 1kg'),(11,'98765432000106','2025-11-15',35.90,6001,'Carne Bovina 1kg'),(12,'98765432000106','2025-11-10',18.90,6002,'Frango Resfriado 1kg'),(13,'98765432000107','2026-03-30',12.50,7001,'Chocolate ao Leite 200g'),(14,'98765432000107','2026-04-15',8.90,7002,'Bala Sortida 500g'),(15,'98765432000108','2027-01-30',9.90,8001,'Detergente 500ml'),(16,'98765432000108','2027-02-28',15.90,8002,'Sabão em Pó 1kg'),(17,'98765432000109','2026-05-30',7.50,9001,'Aveia em Flocos 500g'),(18,'98765432000109','2026-07-15',6.90,9002,'Granola 500g'),(19,'98765432000110','2026-12-31',5.50,10001,'Milho Verde Lata'),(20,'98765432000110','2026-11-30',4.90,10002,'Ervilha Lata');
/*!40000 ALTER TABLE `produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `regiao`
--

DROP TABLE IF EXISTS `regiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `regiao` (
  `ddd` char(2) NOT NULL,
  `nome` varchar(45) NOT NULL,
  PRIMARY KEY (`ddd`),
  UNIQUE KEY `ddd` (`ddd`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `regiao`
--

LOCK TABLES `regiao` WRITE;
/*!40000 ALTER TABLE `regiao` DISABLE KEYS */;
INSERT INTO `regiao` VALUES ('91','Belém'),('31','Belo Horizonte'),('61','Brasília'),('67','Campo Grande'),('65','Cuiabá'),('41','Curitiba'),('48','Florianópolis'),('85','Fortaleza'),('62','Goiânia'),('83','João Pessoa'),('47','Joinville'),('82','Maceió'),('84','Natal'),('51','Porto Alegre'),('81','Recife'),('21','Rio de Janeiro'),('71','Salvador'),('11','São Paulo Capital'),('86','Teresina'),('27','Vitória');
/*!40000 ALTER TABLE `regiao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transacao`
--

DROP TABLE IF EXISTS `transacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transacao` (
  `id_transacao` int NOT NULL,
  `cpf_cliente` char(11) NOT NULL,
  `valor` decimal(6,2) NOT NULL,
  `tipo_pagamento` enum('DÉBITO','CRÉDITO','PIX','DINHEIRO') DEFAULT NULL,
  `parcelas` int NOT NULL,
  PRIMARY KEY (`id_transacao`),
  UNIQUE KEY `id_transacao` (`id_transacao`),
  KEY `cpf_cliente` (`cpf_cliente`),
  CONSTRAINT `transacao_ibfk_1` FOREIGN KEY (`cpf_cliente`) REFERENCES `cliente` (`cpf`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transacao`
--

LOCK TABLES `transacao` WRITE;
/*!40000 ALTER TABLE `transacao` DISABLE KEYS */;
INSERT INTO `transacao` VALUES (1,'12345678901',45.80,'PIX',1),(2,'12345678902',89.90,'CRÉDITO',2),(3,'12345678903',32.50,'DÉBITO',1),(4,'12345678904',156.70,'CRÉDITO',3),(5,'12345678905',78.30,'PIX',1),(6,'12345678906',23.40,'DINHEIRO',1),(7,'12345678907',198.50,'CRÉDITO',4),(8,'12345678908',67.80,'DÉBITO',1),(9,'12345678909',112.20,'PIX',1),(10,'12345678910',43.90,'DINHEIRO',1),(11,'12345678911',234.60,'CRÉDITO',5),(12,'12345678912',56.70,'DÉBITO',1),(13,'12345678913',87.40,'PIX',1),(14,'12345678914',145.80,'CRÉDITO',3),(15,'12345678915',91.20,'DÉBITO',1),(16,'12345678916',38.50,'DINHEIRO',1),(17,'12345678917',176.30,'CRÉDITO',4),(18,'12345678918',64.90,'PIX',1),(19,'12345678919',123.40,'DÉBITO',1),(20,'12345678920',201.50,'CRÉDITO',6);
/*!40000 ALTER TABLE `transacao` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-15 10:56:59
