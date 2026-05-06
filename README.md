## Repository Contents

This repository contains the MATLAB/Simulink files, benchmark scripts, cyberattack scenarios, and datasets developed for the study entitled:

**Design of a Novel Adaptive Logistic PID Controller to Improve Terminal Voltage Response of Synchronous Generators and Cyberattack Detection**

The repository is organized into three main folders:

### 1. AVR System Model

This folder contains the MATLAB `.m` files and Simulink `.slx` model files required to simulate the basic AVR system. It includes the nominal AVR system parameters, PID controller parameters, and time-domain simulation scripts. This folder is provided to present the fundamental AVR system structure used in the study and to allow users to run the baseline AVR simulation. In addition, the file `Transient_Response_LogPID.xlsx` is provided as a reference time-domain response obtained from the Adaptive Logistic PID (A-LogPID) controller proposed in the related study. Researchers may use this file to compare the transient response of their own controller with the reported A-LogPID result under the same AVR system configuration.

### 2. Benchmark for Comparing Controllers in an AVR System

This folder contains the cyberattack benchmark platform developed for testing and comparing different controllers under identical AVR cyberattack scenarios. Researchers can replace the PID controller block in the provided Simulink model with their own controller structure and evaluate its performance under the same SLP, FDI, and DoS scenarios.

The benchmark scripts generate ITAE-based performance results and compare the tested controller with the A-LogPID controller proposed in the related study.

### 3. Dataset for Deep or Machine Learning Research in AVR System

This folder contains the cyberattack dataset generated from the A-LogPID-controlled AVR system. The dataset includes normal and cyberattack scenarios and is intended for artificial intelligence-based studies, including normal/attack classification, FDI and DoS attack detection, and attack type classification.

The dataset includes time-domain voltage responses, attack parameters, performance indices, simulation time, and class labels.

## Description

The files in this repository have been developed as part of the academic study described below. The code, simulation data, and figures are shared to enable reproducibility of the proposed methods and to support further research by the academic community. If you make use of the materials in this repository, you may cite the related publication as follows:

**Citation:**   
🔹 APA   


🔹 BibTeX   


## Paper Information

**Title:**  
Design of a Novel Adaptive Logistic PID Controller to Improve Terminal Voltage Response of Synchronous Generators and Cyberattack Detection

**Authors:**  
Bora Çavdar (boracavdar@ktu.edu.tr), Erdinç Şahin (erdinc.sahin@giresun.edu.tr), Fatih Mehmet Nuroğlu (fmn@ktu.edu.tr)

**DOI:**  


**Journal:**  
IET Control Theory & Applications (Wiley)

**Abstract:**
Automatic voltage regulation (AVR) is an essential component of the stability and reliability of the electrical grid. It is vital that the controller, which has been designed for the purpose, functions in the most optimal manner. This is particularly important with regard to keeping the voltage amplitude within specified limits. In view of the aforementioned factors, the present study proposes a novel controller, designated the adaptive logistic PID (A-LogPID) controller, whose purpose is to address the control challenge in AVR systems. In order to ascertain the most effective controller parameters of the A-LogPID, the jellyfish search (JS) optimization methodology is utilized, with the objective being to minimize Zwee-Lee Gaing’s (ZLG) time-domain performance function. An evaluation of the proposed A-LogPID controller is conducted through a comparative analysis of extant controller structures in the literature. A comprehensive and detailed set of tests is considered, including time-domain analysis, uncertainty in system parameters, and attack performance of the proposed controllers. In performance tests, two distinct cyberattack models involving false data injection (FDI) and denial-of-service (DoS) attacks are used for the first time in an AVR system. The study also introduces a cyberattack detection index for the controllers, complete with a statistical analysis. The data set and models necessary for researchers to measure the performance of the controllers they proposed under cyberattack are available at the link (link will be activated after the review process). The performance assessments clearly show that the A-LogPID controller has a better capacity for dynamic response and resilience in specified scenarios than alternative PID controller methodologies.

## License and Citation

All materials in this repository may be used for academic and research purposes, provided that the related academic publication is properly cited.
