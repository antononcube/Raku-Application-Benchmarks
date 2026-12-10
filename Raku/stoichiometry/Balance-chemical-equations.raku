
use Chemistry::Stoichiometry;

my @equations =
        'K4Fe(CN)6 + H2SO4 + H2O = K2SO4 + FeSO4 + (NH4)2SO4 + CO',
        'KMnO4 + H2SO4 + FeSO4 = K2SO4 + MnSO4 + Fe2(SO4)3 + H2O',
        'K2Cr2O7 + H2SO4 + KI = K2SO4 + Cr2(SO4)3 + I2 + H2O',
        'Na2S2O3 + H2SO4 = Na2SO4 + SO2 + S + H2O',
        'Pb3O4 + HNO3 + H2O = Pb(NO3)2 + PbO2 + H2O'
        ;

my @res = @equations.map(*.&balance-chemical-equation);

#.say for |@res;