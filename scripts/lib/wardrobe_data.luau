-- Clothes for scripts/weapon_loadouts.luau (the wardrobe). Generated: do not edit by hand.
--
-- Names and colours: the clothing catalog of VISE's own menu 1.2.1 (vise-menu.asi), which comes from Kerosene, MIT licence:
--
--   MIT License
--
--   Copyright (c) 2026 ACDevkit and the Kerosene contributors (https://github.com/ACDevkit/Kerosene, https://kerosene.gg)
--
--   Permission is hereby granted, free of charge, to any person obtaining a copy
--   of this software and associated documentation files (the "Software"), to deal
--   in the Software without restriction, including without limitation the rights
--   to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
--   copies of the Software, and to permit persons to whom the Software is
--   furnished to do so, subject to the following conditions:
--
--   The above copyright notice and this permission notice shall be included in all
--   copies or substantial portions of the Software.
--
--   THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
--   IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
--   FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
--   AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
--   LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
--   OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
--   SOFTWARE.
--
-- What kind each piece is and the ways it can be worn: read from the running game (build 1.0.2.1).
-- Packed in strings: only the part that is looked at is unpacked.

local More = require("wardrobe_more")
local Lend = require("wardrobe_lenders")

local Data = {}

Data.BASE = "44E21C90" -- the look most pieces have

-- What a piece covers: T top, O jacket, V vest, B bra, L legs, F feet, S socks, H head, M mask, G glasses, E headphones,
-- N neck, W watch, K bracelet, I rings, U gloves, P bag, A armor, Z dress, Y bodysuit, X costume, D piercing, J grill, Q badge.
-- The game's own names for these places, as hashes.
Data.TAGS = {
    T = "B7174333 2530336D 1D36A415 3F50F104 CDC8E407 C18815D6 1B3E549C D0C4E8D3 C4F25EB5 690FFEE0 2CAA4535 332E92D8 70D4BE6A 0818A780 7C3C43E7 34596CE1 B094E700 05DCC7A8 96B79275",
    O = "B82D0DBA AD664D61 53D302D9 E06D30CE ECE2D351 9DEBFCC2",
    V = "485EE834 52B16A2E 995B4F19 AC641C9A 69BE105F 58FED40C",
    B = "A997270C 05028601 F8B760F6 B26E035D 156C4292 8BE5B104",
    L = "1D4C528A C9A23663 AED56539 917311A8 49C12CE0 F5D208E9 A0E3AB7F DAB87ACE FC364CF7 768BC00A 3E3E663E C78A7E1B 4E347DC1 6EDE472E 121D2B2B",
    F = "D7C6BADD C694E875 F861E7CA 777EC6EF 2393DFC8 ABDEF141",
    S = "7B420F92 0F8C1911 6034E61E",
    H = "9925C067 1D79B81C F9C3EB12 119F1244 FC12C26E 6AA98185 B8F8D0AE",
    M = "7505EF42 AD29236E D06BD5B2 2406AF37 5519B61A BF718B3A D2F55047 398A31B5",
    G = "D49A5421 BE054C73 1C1DD8CE 7A4CDFC3 BD36AE49 3599A872 05CB9F45 77930D83 D52B0F2C AA762282",
    E = "BCC9A791 C721C2AB 29972BF5",
    N = "284F1925 C9789984 357638EA 5FC29285 FE75E818 E55253E8",
    W = "7FE84E9E FA35111F 5B72184A 192E2C0B",
    I = "7939AA29 804BC50D 7B434C9A",
    U = "EABE0032 BF41715D 8947A41C",
    P = "A0D27180 874E227F 1C25FCFF 8D150D40 B699A081 5FA93914 B57E3AA1 9B20585A 6A3525F3 BC87A0F7 F8F6EA7D B6AA477F 36F78B53 198C9A6E BB96160D",
    A = "F8BB65BE D61925EE 67C09EC8 23858DCE DF42DDF8 12805080 8E88BCDE F31023B4 D8814344",
    Z = "E067789F F6DA9DB6 98647411 AC82AD6B 20AAFA4D 5E03C64B",
    Y = "1FA32872 12E116B2 DBF778A1",
    X = "596DBAB8 9C8E8332 A5314752 93D8D754",
    D = "1B2AE76C 0F334493 4835F342 0F327CC6 3F69BB8E 5C2426FA 93D0787E C003799B CC2298F7 DF1E409B",
    J = "B1B19590",
    Q = "3F7F3587 35BC0933 3ABFC3EE A6D134C6 B630098E B2DB83A5 926E2995 C2A0155B BADF078A",
    K = "E42FA6F7 A268ACAA 0CA89E78 40A5043E 793ED641",
}

Data.GROUPS = {
    { id = "tops", name = "Tops", subs = {
        { id = "tshirts", name = "T-Shirts & Tops" },
        { id = "tanks", name = "Tank Tops" },
        { id = "jerseys", name = "Jerseys" },
        { id = "shirts", name = "Shirts" },
        { id = "sweats", name = "Sweatshirts" },
        { id = "hoodies", name = "Hoodies" },
        { id = "jackets", name = "Jackets & Coats" },
        { id = "bras", name = "Bras & Bikini Tops" },
    } },
    { id = "bottoms", name = "Bottoms", subs = {
        { id = "jeans", name = "Jeans" },
        { id = "cargos", name = "Cargos" },
        { id = "joggers", name = "Joggers & Track Pants" },
        { id = "pants", name = "Other Pants" },
        { id = "leggings", name = "Leggings" },
        { id = "shorts", name = "Shorts" },
        { id = "skirts", name = "Skirts" },
        { id = "swim", name = "Underwear & Swimwear" },
    } },
    { id = "shoes", name = "Shoes", subs = {
        { id = "sneakers", name = "Sneakers & Shoes" },
        { id = "boots", name = "Boots" },
        { id = "sandals", name = "Sandals & Slides" },
        { id = "heels", name = "Heels & Flats" },
        { id = "socks", name = "Socks" },
    } },
    { id = "head", name = "Headwear", subs = {
        { id = "caps", name = "Caps" },
        { id = "hats", name = "Hats" },
        { id = "beanies", name = "Beanies" },
        { id = "bands", name = "Bandanas & Headbands" },
        { id = "helmets", name = "Helmets" },
    } },
    { id = "masks", name = "Masks", subs = {
        { id = "ski", name = "Balaclavas" },
        { id = "scarves", name = "Bandanas & Gaiters" },
        { id = "faces", name = "Full Masks" },
    } },
    { id = "glasses", name = "Glasses", subs = {
        { id = "shades", name = "Sunglasses" },
        { id = "goggles", name = "Sport & Goggles" },
    } },
    { id = "extras", name = "Accessories", subs = {
        { id = "watches", name = "Watches" },
        { id = "chains", name = "Necklaces & Chains" },
        { id = "bracelets", name = "Bracelets" },
        { id = "rings", name = "Rings" },
        { id = "earrings", name = "Earrings & Piercings" },
        { id = "grills", name = "Grills" },
        { id = "gloves", name = "Gloves" },
        { id = "bags", name = "Bags" },
        { id = "phones", name = "Headphones" },
        { id = "armor", name = "Body Armor" },
        { id = "gear", name = "Badges & Belts" },
    } },
    { id = "full", name = "Full Outfits", subs = {
        { id = "dresses", name = "Dresses & Jumpsuits" },
        { id = "bodysuits", name = "Bodysuits & Swimsuits" },
        { id = "coveralls", name = "Coveralls & Costumes" },
    } },
}

-- Ways to wear a piece, by the hash of the game's own word for it.
Data.LOOK_NAMES = {
    ["02649836"] = "Under Armor",
    ["03AFCF04"] = "Rolled Up",
    ["0CA9532A"] = "No Belt",
    ["14170357"] = "Rolled Up, No Belt",
    ["1465A09B"] = "Backwards",
    ["1E2F0834"] = "No Socks",
    ["3D26F8C9"] = "Right Only, No Socks",
    ["44E21C90"] = "Standard",
    ["5C65B9F9"] = "Tucked In",
    ["6290E5C1"] = "No Strap",
    ["6345BA27"] = "Untucked, Mid Sleeves",
    ["69D3EE70"] = "Closed",
    ["6FA34840"] = "Left Side",
    ["7374B376"] = "Tucked In, Long Sleeves",
    ["80D6DE59"] = "No Strap",
    ["814A3846"] = "Pulled Down",
    ["82350D8C"] = "No Strap",
    ["82CCD8D0"] = "Tucked In, Rolled Sleeves",
    ["8B0D4335"] = "Untucked, Rolled Sleeves",
    ["8E217644"] = "Over a Cap",
    ["9A2E408B"] = "Under Armor",
    ["9C783318"] = "Open",
    ["9ED83011"] = "Hood Down",
    ["A03CDD16"] = "Hood Up",
    ["B8CCC339"] = "Right Side",
    ["C90F7944"] = "Left Only, No Socks",
    ["CA9B23FA"] = "Untucked, Cap Sleeves",
    ["CF0F312F"] = "Tucked In, Short Sleeves",
    ["D17AD9AD"] = "Under Socks",
    ["D859B1DC"] = "Open, Hood Down",
    ["DCF7C33C"] = "Under Armor",
    ["E8CDDF6B"] = "Under a Hood",
    ["F8A80346"] = "Tucked In, Mid Sleeves",
    ["FE3C0583"] = "Open, Hood Up",
}

-- Pieces with their own ways to wear them: item, then the number of its list.
Data.LOOK_SETS = {
    "44E21C90.CF0F312F",
    "D859B1DC.FE3C0583",
    "44E21C90.0CA9532A",
    "44E21C90.9A2E408B",
    "44E21C90.139790EE.4720AE8E.D9DBBC30.FEE57EBA.CAC5F952.AABEECB5.4052167A.CF0F312F.CA9B23FA",
    "D0E9DCBF.312B3086.3E73C25E",
    "44E21C90.DAFF4881",
    "9ED83011.A03CDD16",
    "D0E9DCBF.2B21D9EB.F656C40F.C13D5833.28884E99",
    "44E21C90.668EB5C3",
    "44E21C90.80D6DE59",
    "44E21C90.1465A09B.E8CDDF6B",
    "44E21C90.80D6DE59.774659A2",
    "44E21C90.02649836.5C65B9F9",
    "44E21C90.90351576.0CA9532A.D0E21464",
    "44E21C90.5C65B9F9",
    "44E21C90.B8CCC339",
    "44E21C90.7FAA202A",
    "44E21C90.82350D8C",
    "D0E9DCBF.3E73C25E",
    "591B8574.05C36E72.8E14AAC1.055E0D5D",
    "44E21C90.D17AD9AD",
    "44E21C90.0CA9532A.14ED889D",
    "44E21C90.7B998593",
    "44E21C90.73115D8B.0CA9532A",
    "9ED83011.A03CDD16.D859B1DC.FE3C0583",
    "44E21C90.21E1446A.0CA9532A.BFDD31CE.03AFCF04.14170357",
    "1CCF16A0.DD6CF7CC.DD68997A.88B2D58C.CEF342B1.CB0C56D7.1D239BF3.F468EF36.615CA16D.7F41186E.8E14AAC1.966174DD",
    "44E21C90.DCF7C33C.CF0F312F.8B0D4335",
    "D0E9DCBF.3E73C25E.F656C40F",
    "44E21C90.13026F85.4052167A.7374B376.F8A80346.82CCD8D0.6345BA27.8B0D4335",
    "D859B1DC.47DD78C2",
    "44E21C90.6290E5C1",
    "44E21C90.95F095C7",
    "44E21C90.CA9B23FA",
    "44E21C90.D80395A6.CCD4C5C9",
    "44E21C90.9B6D7D35",
    "44E21C90.D9E5EE46",
    "44E21C90.D80395A6",
    "44E21C90.DF85A758",
    "44E21C90.FF3873C5.6290E5C1",
    "44E21C90.27539CE7",
    "44E21C90.DAFF4881.814A3846",
    "44E21C90.9C783318",
    "823A5278.C7ED3BEA.591B8574.055E0D5D.67BE405F",
    "44E21C90.C3224719",
    "44E21C90.4720AE8E.CF0F312F",
    "44E21C90.379F7CA8",
    "44E21C90.788C69C1",
    "B986CE90.358F1B00",
    "44E21C90.69D3EE70.8792206E",
    "44E21C90.72E7B539.4B996349",
    "44E21C90.B8CCC339.6FA34840",
    "44E21C90.0EC314C7.0D63AC6A.4818E9C8.3B218482.0CA9532A.13CB4C5A.564E82CF",
    "44E21C90.E8CDDF6B",
    "44E21C90.8E217644.D746BBA4",
    "44E21C90.4E5DCA39",
    "1E2F0834.6FA34840.C90F7944.356E529B.393A35D4.B8CCC339.3D26F8C9",
    "44E21C90.1B93D632",
    "44E21C90.1AFC176E",
    "D0E9DCBF",
    "4D27F6A9.823A5278",
    "1CCF16A0",
    "44E21C90.8FF97ED1.F75298DC",
    "44E21C90.DD6CF7CC.67D422CD.2DCCE421",
}
Data.LOOKS = "011D59831,011EBBEF2,0161CA1E3,0186221C4,019AA11B2,026C65435,0300020B6,03205CDB7,033B84808,043F32849,045CC76A3,058C8F6910,06CE9B2711,06D645B63,0894970C12,08D808C17,0913B88F13,09F7A3CF9,0A42A15614,0AA9F1B23,0B1BCE4D3,0B83A3F014,0CF9AA5014,0D07939915,0DA64A053,0DC216EA3,0F4CC9F44,0F85858516,0F864F0D17,10763B8B12,114EF9387,12C949703,13788DE53,140B933B18,147077F417,14CFC80D19,14F7633D20,15746C4C12,15DAD4DC21,16243BC622,1648036923,16A824617,16CBA42D24,17AF82E719,17BB063B3,1818B66F4,1834442A9,183FFC9725,19F1D6AB13,1B3B55D93,1B90C4AB11,1BBD475A9,1BE2FD8826,1BEE720D27,1CCF08BD17,1D08671E19,1DBC24AC17,1DEDADEC28,1E33795520,1EA20D9C29,1ECE372615,1F69B4A37,1F6D5DEA4,1FAA940117,1FC3527221,2015500F7,2039327930,223335D73,22795B4B14,227BF9213,22E2568E27,23C0CDBF4,23CC54548,23FD2EEE3,2442B9063,247B4D1119,24DDA09423,2532FE1612,258B784E31,2693040F3,26C6DBD76,26C6F3E513,2861BC0E32,2900AE7712,295FD6EA33,2A05431F28,2A37402B28,2A8B7F6934,2BC0650611,2BE2A93935,2BE6AFC37,2C01272117,2C653A6936,2CDFA0D612,2CFDE87E37,2D4CF86717,2D949F8938,2DAAC14C25,2DABD56317,2DCAC8A09,2F3C502C16,2F92B95F7,2FD6E3FD10,310A1C5427,31656AEC3,3385E91539,33AE83CD5,33BA6DB24,33BDFDD414,33C695C740,33E696893,3407BC523,346B0F3D13,35C46B404,3637FDD414,36875E0616,36E85F413,3765D6DF3,378FA3047,385F0F2B19,386BCAF712,39F5287314,3A52A2C813,3A8AAEEF3,3B8E026D9,3BFC95AE41,3C7515723,3C90732C17,3CA0051817,3CA5F7B633,3D388D1030,3E4F39A93,3F4CB8D927,3F5507C13,40A550833,40B78E1F12,40E1EEB428,439808F03,43BCF80B3,443751DB9,4476C8C825,44DBE88B42,4518F2603,4539EA1F43,4544717C3,4636B7CD14,464577AE18,46B047A027,46F4D9D244,46F84A7620,477948CC3,484BB7DB17,48508C063,48575D4C45,48FC811128,4947D1553,49E1B68A13,4A0351193,4A4C94544,4A5C93B617,4CE70E1D16,4D54EB069,4DAFC1C613,4F1FD99727,4F319A6D6,4FE62BA417,5071BD4A3,51B0D59114,521C70D645,52C41B2B20,538D39BD30,53D7380E14,543B1DB816,54DDB8BE30,553B64503,5548978528,557A4DBB13,55D755703,569D8C0E42,58015EBE3,580D634E14,588726DD7,588C7D0144,591711D943,5922EECB20,59CC8DD27,5B0CC42914,5B0FAA6E16,5BEE36D917,5C4EF1EB20,5CB2060145,5CD4209B3,5DC83A9B10,5DDED85F7,5E89C11519,5EB98CAF3,5EE07AD33,5F6C8E4019,5F6E710C14,5F83656D13,6011CF4212,6042DF355,60740E8322,607CF1F210,614EAD3C12,617AEA3917,62AE0A735,62BD990619,6302D5089,630A330828,6315315118,63A017A09,6452342825,6452D4D546,649E572324,65AFD13E47,65DB34CE48,661296B59,665284BD3,67D9CB183,683E9B0A3,683EA5C514,685B655E35,6A6C0B258,6A97658E14,6AB504EA7,6AB9230D22,6BCB56A110,6C7B677E9,6C933D4F7,6D55C60132,6DB097E620,6DDA00E03,6E0DC30E3,6E2224909,6E5E2C0A25,6E728DA910,6EBEC92D28,6EC63D3743,6F88A32D17,6FA72E9825,70254E6635,70B0E0A18,70B3D7367,70B706D944,70BBC12E43,711EBC427,7137B2CF9,7141718530,723FF14A12,7291D2F929,734B85F83,735AD27528,74707C0812,755C35489,758B2DE749,75DD841712,7641DBFB50,778D27323,7858010F14,78F6433710,7955876121,7972422E25,79CDD26E42,7A3F6FE33,7B0F8C4A17,7B3A04FB9,7B4B0B4421,7B4B6DAA7,7BD91A253,7C1E190C3,7C2FE4B03,7D06487625,7D5954EB7,7D8410E041,7DF8ABE817,7E346CAC10,7E9BB90125,7ECC178F3,7ED0407149,7F18C3485,7F3D85E912,7FAA11A135,7FD2CA359,7FE44D8C9,8126E9403,81A1656E48,81C83BB73,81CAB0147,830D28E013,83865E923,845931466,84CDE3A07,858A9B9312,85D3300651,86530F363,868DDD7B9,8691192114,873D47A23,8761DA4845,878EC14814,88C3356341,88DA602E33,88F036593,88F2A24414,8907283917,898D03B93,8A8C020B28,8B0EE56725,8B3649F424,8B4E776F43,8BB119A810,8C173BF116,8C20771342,8C5F3BB352,8C73A9E83,8D1213B015,8D2478DA3,8D5B76C812,8D67A5AE14,8D98AFDF21,8DFEB5F43,8E22BEB83,8EA8921531,8ECBB36F41,8F51ED0D25,8FD72E359,9050DA7A3,9105E4DC49,913E416B7,918AF9F123,91A745C13,91E0D92F3,9240483E7,9287928C17,9368231753,938996B312,93ED5EC63,9406A31E6,94D4BA7527,9544070012,955F61AA3,95B520E09,960AE56220,96178BE543,96B69F103,96BCBC6A17,97EF550E54,981906CE7,98D147CD17,9903A28A3,992397A11,9982FF2F25,99AAD10D41,9C36858F6,9CAC189F7,9CD24E5A21,9E2FF78654,9E44BBC88,9EEACE3414,9F06F7E63,A01E4C1317,A0367D273,A1183A5F55,A160F2417,A320126925,A322D71127,A36BE5C67,A39C3BEA7,A3E4AFC048,A43BAEFC4,A482045F3,A4B7136153,A4CF18E725,A4D436FA56,A4DD177D9,A4E1DF9B41,A589720857,A5AC3CFB3,A66D06E458,A6779A8D22,A707BD6E3,A79763E421,A7C2BD0217,A86884D43,A901B15224,AA84BFA312,AAE07AF054,AC5C6AB059,AD8BA80E9,ADAE6BBB14,AE0806645,AE266AD39,AEED4CF128,AF0A01D17,AF1C80AB3,AF376E4C9,AFA93E2442,AFB2355560,B0319C8217,B0B330AF25,B0C355D816,B2DEB3809,B355DEDA55,B3D7869D7,B3E1300D9,B42C79C314,B50E0DC45,B540B9BC3,B6DE39E525,B6F0DB8712,B719768A55,B7511F9814,B85F971013,BA1D2D8A20,BC6F388F6,BC71AD833,BCCCE68C28,BDBCCAD319,BE01B6273,BE0AF06716,BE11080414,BED309A014,BED5C9D425,BF0EE24D7,BF66B20314,BF94D9657,C0159BB914,C019B5A03,C0EAC5B35,C0ED168F21,C1B815F19,C1BEC79817,C2087F543,C287D45825,C32C10D53,C3A4532619,C3B8786A16,C46F2C9B7,C4B1218317,C4B6175E14,C5214BCC5,C5995E5F27,C6D127E83,C781EA5141,CA01605819,CA93833D35,CA966C147,CAD9C45810,CBAD5EE961,CC0ED3403,CC33049410,CC433BBF13,CC80347614,CD46F4C97,CDAA0AAE3,CE72AE4B14,CE737F2148,CF82214910,D05ADC0917,D064ACAB14,D0986D5925,D12F9C6C17,D183940016,D222A6D43,D320D9983,D3B3B81239,D3D076E925,D47238C19,D54AFDC227,D5E007C414,D673EE715,D683C52817,D71652AC3,D74B96C73,D7AF164B3,D8D0AB2A1,D94CB09F8,D95E46216,D9BFE38117,D9DAE9223,DA4980BF25,DC20DCA051,DD0039B94,DD444BEE14,DD56659014,DDAA75D617,DE00E34317,DEA658C214,DEEE94787,DF24C08E10,DF5CA0F348,DF8DAE753,DF9C4D7C12,E03A316D16,E044705E62,E04D3AA717,E1390F0D45,E1458BE516,E244EEE534,E24D908544,E2D6E4B64,E3F8C1FE17,E46F7C353,E46FDD9421,E693407F12,E6AC49646,E6E13A7A32,E6EA0B0235,E733A19727,E74CC9DC3,E7D8DA2E3,E9AFBB8F3,EA0310B85,EA653BB73,EA67792D51,EB51A0A59,EBA278357,EC03243225,EC27A5EC22,EC767F0A7,ECA3855863,ECB9655414,ECE3EB2D14,EDBD39313,EDD918F67,EDF4AB3525,EE2CA28464,EE32F11A21,EECF8B973,EF525F743,F01CCFFF65,F0397E592,F0DBFD2D14,F0EC905840,F11C5D686,F167651310,F1E962133,F31F7A1724,F32D1FA920,F400125334,F46E8C9D7,F47BA1013,F5F852DD3,F64F7C7B9,F7016E2233,F767B83D9,F76CD06D19,F8511DD031,F8C83F3B10,F948AFBF35,FA16812E14,FB1D65983,FB36335B20,FBD65FDC3,FC93C2959,FCD1FABB12,FDA3737455,FE46AC8E17,FF263EB55,FFBEEE9328"

-- Pieces whose clothes have another number than the piece itself.
Data.KITS = { ["916416E4"] = "FCD26D04", ["4E50A4A8"] = "8F13C862" }

-- Plain clothes for a place that must not stay empty.
Data.PLAIN = {
    { T = "6E7F7BAE", L = "E929A20B" },
    { T = "A8A35568", B = "A9A944AF", L = "C2BE864D" },
}

local COLORS = "Black|Black 2|Brown|Brown 2|Brown Camo|Brown Camo 2|Earthy Green|Earthy Green 2|Black & Lime Green|Black, Red & Yellow|Ginger Pinstripe|Stained Gray Melange|Black Paisley|Forest Green Paisley|Navy Paisley|Scarlet Paisley|Green Paisley|Magenta Satin|Orange Paisley|Black & White Ornate|Leopard Print|White & Teal Tie Dye|Tricolor Camo|Neon Pink, Gray & White|Cherry Red|Vibrant Blue & Red|Cinnamon|Blue Graffiti Print|Orange Graffiti Print|Earthy Camo|Gray Heather Melange|Black & White Checkered|Blue Checkered|Gray Moss Skull Print|Olive Duck Camo|Duck Camo|Apricot Tropical Print|Aqua Fish Scale Print|Aquamarine-Orange Ombre|Chartreuse Tropical Print|Classic Blue|Coral|Dark Slate Tropical Print|Hot Pink-Sky Blue Ombre|Light Pink Tropical Print|Magenta|Muted Brown|Pale Blue|Pale Blue Tropical Print|Rich Olive|White|Navy & Green Tiger Camo|Red|Black Glitter|Bronze Glitter|Fuchsia Rhinestone|Fuchsia|Olive|Pale Gold|Tiger Print|Aquamarine|Dark Gray|Gray Space Dye Melange|Black Camo|Light Yellow|Mint|Muted Red|Dusty Blue|Yellow|Black & Silver Rhinestone|Silver & Black|Black & Gold Chain Print|Black Studded|White Studded|Yellow-Orange Ombre|White & Gold|Black Botanical|Chartreuse Sequin|Coral Sequin|Gold Glitter|Light Blue Floral|Black Leather|Brandy Leather|Brown Leather|Chestnut Leather|Chocolate Brown|Dark Brown Leather|Tan Leather|Tan Suede|Brown Suede|Dusty Pink Leather|Ecru Leather|Taupe Leather|Beige Snakeskin|Black Suede|Warm Brown Suede|Chestnut|Cedar Patent Leather|Pre-Faded Brown Leather|Stone Suede & Green Fade|Almond Snakeskin|Black Patent Crocodile|Brown Snakeskin|Burgundy|Cream Leopard Snakeskin|Dark Brown Leopard Print|Black Mono|Faded Black|Stained Burgundy|Black Crocodile|Dark Brown|Dark Taupe|Light Brown|Tan|Gray|Faded Black Leather|Black Leather & Gray Sole|Black, Lime & Blue|Distressed Black|Distressed Dark Brown|Distressed Faded Black|Ecru Suede|Cheetah Print|Taupe Suede|Faded Beige|Snakeskin & Brown Leather|Gold|Onyx & Walnut|Walnut & Ivory|Light Tan|Tan & Chestnut|Walnut|Silver|Beige & Black|White & Black|Rose Gold|Brown Resin|White Resin|Black Steel|Black Obsidian|Love Is Love|No Cap, Bro|US Flag|Blue|Coral Floral|Light Yellow Floral|Lilac Floral|Sky Blue Floral|Black Lace|Chartreuse Lace|Oyster Lace|Red Lace|Bright Green|Golden Yellow|Midnight Blue|Fuchsia Glitter|Ivory Glitter|Dark Faded Indigo|Icy Blue Broderie|Rich Olive Broderie|Teal Glitter|White Broderie|Scarlet & Black|White & Black Outline|Aquamarine & Fuchsia|Black & Aquamarine|Fuchsia & Aquamarine|Black Space Dye Melange|Dark Red|Gray Camo|Dark Gray Heather Melange|Black & White|Light Gray Heather Melange|Baby Blue|Gray Digital Camo|White Heather Melange|Black Sequin|Fuchsia Lace|Lilac|Black & Red|Baby Blue & Ocean Blue|Black & Taupe|Black US Flag|Burgundy Floral|White & Navy Striped|White US Flag|Black Velvet|Electric Blue Velvet|Neon Orange Velvet|Black & Gold|Dark Taupe & Gold|Deep Green|Ivory|Teal & Orange Brushstroke|Black & White Velvet|Purple & White Velvet|White & Black Velvet|Black & White Diagonal Striped|Mauve Striped|Beige|Bright Teal|Lavender|Muted Blue|Ruby Red|Sandstone|Black Oil Slick|Gold Chain Bolts|Stockyard Design|Orange|Leafy Camo|Blood Red|Chartreuse|Light Blue Glitter|Light Teal Glitter|Vibrant Magenta|Light Teal|Faded Red|Deep Red|Storm Gray|Icy Blue|Grass Green & White|Faded Gray|Blue & White Paisley|Cream & Denim Heart|Desert Camo|Fern Green|Raspberry|Ginger|Olive Camo & Black|Purple Camo & Black|Stained Gray & Black|Black Straw|Natural Straw|Stone|Gray & Beige|Stained Navy & White|Black Fish Logo|Black Stag Logo|Deep Blue|Gray Moss|Red & White|Ecru|Olive Camo|Brown Raffia|Navy Botanical|White & Black Floral|Charcoal & White|Light Blue|Black & Pink|Black & Pink 2|Forest Green|Olive & White|Gray Moss Camo|Deep Gray|Dark Slate|Deep Gray & Black|Black & Reflective Logo|Dark Red & White|Gray Space Dye & White|Deep Gray & White|Light Gray Melange & White|Indigo & Red|Navy|Red & Navy|Cream|Russet|Soft Blue|Forest Camo|Light Faded Indigo|Sand|Tan Camo, Blue & White|Gray Heather Melange & White|Dark Blue & White|Fern Green & White|Orange & Blue|Blue & Red|Almond & Dark Red|Green|Aqua & Pink Camo|Aqua Camo|Moss Camo & White|Red, White & Navy|Violet & Yellow|Neon Orange & White|Muted Red & Ivory|Cream & White|Sage Green & White|White & Navy|Forest Green & Ivory|White & Red|Slate, Brown & White|Dark Blue & Yellow|Sandstone Digital Camo|Dark Teal|Green & White|Moss Green|Deep Olive|Light Teal & Yellow Mesh|Black & Yellow|Black Mesh & Red Flames|Leafy Camo & White|Grass Moss Tiger Camo|Black & Gold Logo|Classic Blue & White|Faded Black & White|Honey|Light Indigo|Medium Bleach Wash|Emerald Green|Indigo & Beige Mesh|Black Munch Mas|Blue-Green Camo|Ecru Studded|Raw Indigo Studded|Hot Pink & Aqua|Deep Blue & Orange|Orange & Cyan|White, Cyan & Orange|Purple|Coral & White|Cornflower Blue & White|White & Blue|White & Magenta|Black & Orange|Dark & Vibrant Blue|Dark Blue & Lime|Moss Green Camo|Neon Red & White|Red & Black|Turquoise & White|White & Cyan|Black, White & Pink|Coastal Blue & White|Light Sand Wash|Muted Green|Brown Digital Camo|Green & Gray Tiger Camo|Green Duck Camo|Black Satin & Gold|Black Satin & Silver|Gold Satin|Indigo|Taupe|White Satin|Deep Olive Camo|Earthy Green Camo|Blue Digital Camo|Khaki Digital Camo|Slate Gray|Camel|Black Contrast Stitch|Navy & Olive Tiger Camo|Earthy Green Peckerwood|Green & Brown Camo|Gray Olive|Rust Red|Anthracite|Dark Blue|Dark Green|Dark Sand Wash|Light Beige Contrast Stitch|Medium Faded Black|Green Digital Camo|Distressed Olive|Drab Camo|Earthy Digital Camo|Salamander Camo|Cow Print|Monochrome|White, Green & Pink|Black & Teal|Pink & Teal|Platinum|Gunmetal|Dull Silver|Beige & Brown|Brown & Gold|Faint Pink & Blue|Pink & Blue|White & Brown|Black & Silver|Powder Blue|Neon Orange|Plum|Red Snakeskin Sequin|Black, White & Gold|Light Blue Lace|Neon Orange Lace|Plum Lace|Black & Pink Floral Glitter|Lilac Glitter|Vibrant Blue Sequin|Black Floral Diamante|Green Tartan Plaid|Black Crochet|Faded Blue|Ivory Crochet|Light Blue Crochet|Purple & Green|Russet Crochet|White & Black Striped|Black Monogrammed Twill|Cornflower Blue|Black Pinstripe|Black Rhinestone|Bronze Snakeskin Sequin|Midnight Blue Pinstripe|Muted Brown Plaid|Tiger Print Sequin|Black-Gray Slanted Checkered|Newspaper Print|Anthracite Snakeskin|Red Crepe|White Crepe|Chartreuse Crepe|Chartreuse Rhinestone Lace|Red Satin Diamante|Charcoal|Lime Green|Pale Teal|Light Pink|Multicolor Abstract|Diamond|Yellow Topaz|Gold & Silver|Silver & Diamond|Gold & Black Diamond|Gold & Diamond|Silver Embossed|Silver 2|Black & White Wires|White & Red Wires|Putty|Nude|Yellow & Blue|Black Paint Stained|Black & White Spikes|Cracked Earth|Metallic Stars|White & Red Spikes|Wings of Flame|Navy, Red & Silver|Weathered Red|Peach Beige|Black Skull Print & Orange|Silver & Green|Leafy Camo & Orange|Gray & Blue|Black & Smoky|Leafy Camo & Brown|Bronze & Brown|Clear Black & Blue|Green Flecked & Orange|Classic Blue & Smoky|Walnut & Orange|Aqua & Black|Blue & Black|Chartreuse & Blue|Gray & Blue-Purple|Tortoiseshell & Brown|Yellow & Black|Black & Blue|Black & Gray|Leafy Camo & Black|Brown & Amber|Brown Gator & Smoky|Black & Pink-Orange|Orange-Brown & Pink|Pink-Black & Purple|Olive & Blue|Neon Camo|Black & Green|Ecru & Pink|Magenta & Orange|Red & Yellow|Silver & Purple|Gold & Diamond Bejeweled|Gold & Pink Bejeweled|Gold Panels|Gold Window Frame|Gold Canine Panels|Retro Pixelated|Sand with Brown Band|Black Woven|Chocolate Woven|Cream Woven|Dollar Bills Print|Gray Olive Gingham|Green Acid Wash|Green Palms Print|Taupe Snakeskin|Worn Black|Brown Plaid|Brown Woven|Earthy Green Linen|Seafoam Palm Print|White & Green 420 Print|Worn Green Camo|Blue Animal Print|Gator Skin|Snow Leopard|Green, Red & Blue|Brown with Blue & Red Band|Light Multi Stripe|Light with Black Band|Light with Navy Band|Natural with Maroon Band|Yellow & Pink|Dark Gray Denim|Deep Gray Marquee|Gray Bleach Wash|Dark Brown Straw|Light Brown Straw|Black Diamante|Black Leather Studded|Light Pink Leather|Light Pink Leather & Gold|Light Tan Snakeskin|Lime Yellow|Red Snakeskin|Silver Diamante|White Leather|Black Polyester Mesh|Brown Polyester Mesh|Cream Padded Leather|Woven Straw|Black & Black Acrylic|Champagne & Clear Acrylic|Silver & Clear Acrylic|Silver & Iridescent Acrylic|Gray & Lime Green|Iridescent Blue|Black Fiberglass|Gray Gloss|Matte Green Star|White Gloss|Black & White Stripes|Matte Black|Matte Green|Iridescent Green & Gold|Pearlescent White|Fluoro Green & Black|Brown & Gold Striped|Iridescent Orange|Matte Brown|Space Gray|Off-White|Blue Paisley|Olive Paisley|Stained Deep Gray|Black & White Text|White & Camo Logo|White & Charcoal Text|Gray & White|Gray & Black|Cool Blue|Iron Gray|Chocolate|Tangerine|Gray Hunting Camo|White Hunting Camo|Sage Gray|Gray Sweat Fleece|Dark Blue & Red|Stained Navy|Steel Gray|Black, Beige & Red|Dark Red, Gray & White|Black Distressed Leather|Medium Faded Indigo|Light Faded Black|Faded Olive|Ivory Leather|Muted Brown Leather|Dark Blue & Cinnamon|Ivory & Black|Stained Light Tan|Stained Slate Gray|Brown Distressed Leather|Burgundy Suede|Cedar|Cedar Suede|Gray Moss Suede|Dark Faded Black|Indigo Checkered|Indigo Pinstripe|Two-Tone Indigo|Black, White & Yellow|Blue Pinstripe|Medium Sand Wash|Anthracite Plaid|Red & Ivory|Black & Fuchsia|Black, Aquamarine & Fuchsia|White & Black 2|Black Ripstop|Gray Camo Ripstop|Black Ripstop 2|Light Beige|Black & White Reflective|Navy, White & Gold Bands|Navy, White & Red Bands|Raw Indigo|Light Sage|Faded Indigo|Black, Orange & Yellow|Stained Moss Green Camo|Navy & Red Bands|Red & White Bands|Navy Zipped|Navy Zipped 2|Lilac Lace|Midnight Blue Lace|White Lace|Black Overdye|Dark Indigo Striped|Faded Indigo & Gray Collar|Light Indigo Striped|Patch Detail Faded Indigo|Faded Indigo Contrast Collar|Faded Slate Gray|Sand Wash & Gold Embroidered|Black & Leather Sleeves|Black Nylon|Light Pink & Raspberry|Navy & Royal Blue|Black, White & Blue|Navy, Red & White|Deep Gray Pinstripe|Pewter Pinstripe|Taupe Pinstripe|Light Gray Wash|Taupe U.S. Army|Ash Gray|Warm Taupe|Navy, Orange & Leather Sleeves|Cream & Brown Pinstripe|Olive 2|Warm Gray|Black & Gold Jacquard|Black Satin|Navy Velvet|Oyster Satin|Pale Blue Linen|Pastel Blue|Plum Jacquard|Sun Bleached Indigo|Black & Pale Gold|Warm Taupe & Black|Worn Beige|Black & Hot Pink|Black Zipped|Bright Teal & White|Bright Teal Zipped|Light Teal Zipped|Midnight Blue & White|Light Gray|Light Gray Wash Paisley|Light Faded Indigo & Silver|Blossom Pink|Light Stonewash|Medium Stonewash|Black Acid Wash|Light Indigo Acid Wash|Faded Dark Indigo|Stone Gray & Black Stitching|Faded Chocolate|Faded Cocoa|Faded Sand Wash|Dark Faded Indigo 2|Light Bleach Wash|Black & Gold Tiger Print|Bleached Black|Bleached Indigo|Dusty Blue Camo|Stained Sand Wash|Distressed Brown Leather|White & Orange|Blue & White|Yellow & Violet|Pewter & Hot Pink|Stained Light Blue & White|White & Red Logo|Stained Navy & Yellow|Midnight Blue & Red|Cyan & Orange|Navy, Red & Yellow|Stained White & Cyan|Faded Red & Gold|Blue & Orange|Bright Teal, Pink & White|Navy & Red|White & Hot Pink|Neon Pink|Faded Cyan & Orange|Rich Olive & White|Gray Heather Melange 2|Pale Gray|Deep Gray & White Stripe|Black Heather Melange|Scarlet & Black Logo|Aquamarine & Black|Black & White Stripe|Black & Gray Stripe|Gray Space Dye & White Stripe|Ecru Pastel Tie Dye|Gray Melange Bleach Tie Dye|Navy Bleach Tie Dye|Red Bleach Tie Dye|White Heather Melange & Navy|Anthracite & White|Gray Moss & White|Forest Green & Taupe|Soft Blue & Navy|White Heather & Black|Muted Sage|Cream & Green Stripes|Lime Green & Black Stripes|Navy & White Stripe|Olive & White Stripes|Vibrant Red & Black Stripe|Ivory & Black Stripes|Midnight Blue & White Stripes|Sage Gray & Ivory Stripes|Navy, Red & White Stripe|White & Black Stripe|Black & Olive Patterned|Cinnamon Striped|Gray & Lime Zebra Print|Black Linen|Dark Blue Linen|Russet Linen|White Linen|Blue Striped|Dark Brown & Beige|Ivory & Red Stripe|Light Pink Ombre|Raspberry Striped|White & Gray|Yellow & Brown Stripe|Black Distressed|Chestnut Distressed|Gray & White Striped|Dusty Pink|Khaki|Black & White Checked|Brown Leather Checked|Gray Camo & Roses|Black & White Paisley|White & Cinnamon|Slate Blue|Beige Suede|Black Leather 2|Gray Suede|Rich Blue & Black Leather|Warm Brown Leather|Almond Leather|Aquamarine & White|Fuchsia & White|Grayscale Zebra Print|Snakeskin|White & Black Dotty|Black & Light Brown|Black & Lime|Monochrome Geometric|Olive Camo & Lime|Polished Black & White|Cranberry|Black & Olive Marbled|Blue Denim|Cool Gray Canvas|Dark Blue Mesh|Faded Black Suede|Olive Canvas|Olive Suede|Warm Brown Canvas|Cream Camo|Cream Linen|Gray & Brown|Almond|Black & White Sunburst|Silver Snakeskin|Beige & Green|Black Leather & White|Brown Leather & Lilac|Tan Leather & Brown|Cream Suede|Off-White Leather|Soft Green|Oyster|Ivory & Gold|Black Ornate|Black Tricolor Sole|Blue & Green Alien|Camo & Roses|Cool Blue & Magenta|Cyan-Light Orange Ombre|Hot Pink-Coral Ombre|Light Blue & Blue|Navy-Cyan Ombre|Pink Camo|Royal Blue & Navy|Silver Glitter|Snakeskin & Black|White 2|Coral 2|Gray & Green Camo|Olive Digital Camo|We Are Not Alone Graphic|Black Camo & Roses|Blue Leopard Print|Green Camo & Roses|Black Raffia|Ginger Raffia|Pale Peach Raffia|Camo & Orange Text|Gray Leather|Green Text Marquee|Forest Green Crocodile|Ocher Leather|Anthracite Canvas|Faded Black Canvas|Moss & Oxblood Canvas|Moss Canvas|Olive & Black|Pewter|Pewter Camo Canvas|Storm Gray Canvas|Toffee Canvas|Walnut Leather|Navy & Orange|Red Paisley Leather|Black & White Snakeskin|Cream Leather|Weathered Black Leather|Pastel Pink Paisley|Multicolor Eyes|American Angels|Blue Shooting Stars|Charcoal Gun Paisley|Green Gun Paisley|Navy & White Stars|Protecting Your Rights|Charcoal & Gray Paisley|Red & White Paisley|Red, White & Blue|Abstract Pattern|Abstract Tiles|Beige & Green Camo|Dark Olive|Blue Abstract Scales|Pale Blue Tie Dye|Gray Moss Abstract Scales|Pink Lashes|Multicolor Skull|Tortoiseshell & Black|Clear Walnut & Brown|White Mirrored|Gold & Purple|Silver & Brown|Silver & Smoky|Gold & Yellow|Gold & Black|Gold & Brown|Gold & Burgundy|Gold & Gray|Silver & Mirrored|Rose Gold & Brown|Gold & Black Lens|Gold & Pink Lens|Rhinestone & Black|Yellow-Blue & Black|Black-Blue & Black|Black & Purple|White, Pink & Teal Retro|Green & Blue|Platinum & Smoky|Silver & Gray|Burnt Orange & Blue Lens|Clear Orange & Blue|Clear Red & Blue|Clear Teal & Blue|Clear Yellow & Blue|Dark Tortoiseshell & Black|Earthy Green & Smoky|Sandstone & Brown|Sandstone & Brown 2|Sandstone & Pink|Tortoiseshell & Purple|White & Purple|Black & Brown|Cedar & Yellow|Gold & Blue|Silver & Yellow|Tortoiseshell & Yellow|Neon Green Refractive|Gold & Green|Bronze & Blue|Clear Blue & Brown|Clear Brown & Brown|Clear Gray & Pink|Gold & Clear|Red Tortoiseshell & Olive|Rose Gold & Amber|Pale Gold & Pink|Platinum & Teal|Charcoal & Black|Tortoiseshell & Navy|Gold & Pink-Orange|Gold & Red|Gold & Violet|Platinum & Blue-Green|Silver & Blue|Brown & Green|Clear & Purple|White & Pink|Gray Tortoiseshell & Yellow|Black & Black|Orange & Gold|Gold & Amber|Gold & Olive|Silver & Chartreuse|Silver & Clear|Walnut & Blue|Gold & Orange|Black Geometric & Blue|Black, Pink & Green Abstract|Blue & Brown|Blue Ombre|Blue Speckled & Black|Brown & Olive|Checkered Flame|Coral & Blue|Gray & Pink|Gray Geometric & Blue|Green & Reflective Blue|Green Tiger & Blue|Light Blue-Hot Pink Ombre|Light Pink & Black|Magenta & Black|Mint & Black|Mint, Pink & Blue|Neon Orange Ombre|Olive & Orange|Orange Speckled & Black|Pink & Black|Purple Tiger & Black|Red & Black 2|Tortoiseshell & Blue|Vibrant Blue|Violet & Black|White, Red & Gray Geo|Yellow, Mint & Blue|Black, Orange & Green Geo|Black-White & Teal|Brown & Black|Cherry Red & Orange|Clear & Pink|Clear Chartreuse & Brown|Clear Red & Brown|Clear Teal & Brown|White & Purple 2|Black & Blue Lens|Clear & Green Lens|Dark Brown & Brown Lens|Red & Smoky Lens|Clear Tan & Brown|Clear Gray & Blue|Tortoiseshell, Black & Red|Lilac & Brown|Stone & Brown|Gold Polarized|Gold, Silver & Black|Maroon & Black|Black & Brown Striped|Olive & Green Striped|Almond & Gray Striped|Aquamarine Paisley Print|Black Crochet & White Stripes|Black Silk|Blue & White Stripes|Forest Green Tiled|Ivory Multi Swirl|Ivory Swirl|Orange Ombre|Satin Nola Speedboat Print|Scarlet Crochet|White & Embroidered Stripes|White Crochet & Blue Stripes|White Silk|Deep Green Viscose|Terracotta Striped|Blue Viscose|Dark Blue Viscose|Russet Viscose|White Viscose|Deep Green & Bright Teal|Icy Blue & Eggplant|Navy & Gray|Faded Light Indigo|Brown & Beige Plaid|Dark Green & Orange Plaid|Gray Plaid|Green, Red & Orange Plaid|Blue Painted Landscape|Dark Brown Floral|Jazzy Block Print|Marsala Hula Girl|Navy & Gold Hula Girl|Navy & Red Hula Girl|Navy Lion Fish|Red Octopus & Corals|Red Tiger Print|Teal Cow Print|Teal Palms|Tropical Leaf Print|Yellow Lion Fish|Black & Brown Palms|Black & Gray Floral|Blue Americana Print|Blue Beach Tile|Blue Gator Print|Blue Hula Girl|Blue Samurai Koi|Blue Sealife Blocks|Blue Tropical Huts|Brown Floral Block Print|Brown Retro Bullets|Burgundy Leaf Print|Burgundy Trouard's|Dusty Blue Palm Print|Faded Black & Brown Leaves|Green Gator Print|Green Palms & Flowers|Orange Gator Print|Rainbow Vintage Map|Soft Green Desert Island|Teal Tropical Leaf Print|Vibrant Floral Print|White & Autumn Leaves|White & Blue Leaves|White Desert Island|Yellow Americana Print|Yellow Greco Floral|Yellow Tropical Huts|Black Embroidered|White Embroidered|Deep Green Linen|Black & Pink Floral|Champagne|Blue & White Grid Checked|Red & Gray Grid Checked|White & Brown Striped|Black & Beige Plaid|Black & White Plaid|Blue & White Plaid|Faded Red & Blue Plaid|Baby Blue & Brown Plaid|Blue & Purple Plaid|Blue, Red & White Plaid|Cream & Orange Plaid|Gray, Brown & Pink Plaid|Red Plaid|Red, White & Blue Plaid|Stained Green Plaid|Cream & Black Polka Dot|Bleached Slate Blue & Red|Dusty Pink & Blue|Faded Black & Gray|Purple & Orange Camo|Beige Botanical|Black Jacquard|Blue & White Striped Edge|Brown Botanical|Brown Windowpane Plaid|Ivory & Brown Striped Edge|Baby Blue Pinstripe|Black & Gold Bib|Burgundy Satin|Champagne Satin|Icy Blue Satin|Light Beige Pinstripe|New Navy Satin|Olive Linen|Sandstone Linen|Black Checkered Satin|Warm Brown Satin|Dark Indigo Denim Effect|Indigo Denim Effect|Light Indigo Denim Effect|Deep Gray & Beige|Faded Red & Black|Navy, Blue & Red|Rust Red & Beige|Gray & Red Plaid|Orange & Red Plaid|Pale Blue & Gray Plaid|Peach & Cream Plaid|Off-White & Blue|Off-White & Gray|Off-White & Gray-Blue|Off-White & Green|Off-White & Ocher|Brown & Gray Plaid|Gray & Blue Plaid|White & Gray Striped|Navy Windowpane Plaid|Red Buffalo Plaid|Sand Buffalo Plaid|Forest Green & Gold|White & Burgundy|Faded Maroon|Beige Duck Camo|Brown Disheveled|Earthy Green Duck Camo|Faded Beige Digital Camo|Faded Gray Olive Camo|Muted Green Distressed|Navy Disheveled|Hickory Denim|Beige & Black Striped|Neon Botanical|White Seersucker|Cinnamon Gothic Script|Cinnamon Gothic Script 2|Red Gothic Script|Red Gothic Script 2|Grass Green|Cinnamon Paisley Print|Black & Cream Mesh|Sun Bleached Black|Sun Bleached Gray Melange|Sun Bleached Navy|Dark Teal & Palm Stripe|Scarlet & Palm Stripe|Salmon|Blue & White Two-Tone|Indigo-White Ombre|White Bleach Wash|Gray & Aquamarine|Gray & Fuchsia|Black & Black Logo|Black & Red Logo|Black & White Logo|Black Mesh & White Logo|Gray Gradient Mesh & Red Logo|Dark Red & Black|Black & Gray Stitching|Black & White Stitching|Pale Gray & Red Stitching|Warm Brown|Cyan Tiki Skull|Camo|Light Blue Block Print|Seafoam Green Block Print|Faded Black Rhinestone|Flat Gray Sand Wash|Gray Lightning Strike|Khaki & Gray Tiger Camo|Black & White Marbled|Blue Floral Line|Blue Horizontal Stripes|Navy Floral|Red Floral Line|Teal Green Checkered|Bright Orange|Faded Black Overdye|Light Indigo Bleached|Cream Bunny Print|Cyan & White|Black Cotton Pinstripe|Steel Gray Plaid|Faded Navy|Green & Gray Camo|Green, Gray & Brown Camo|Orange-Teal Ombre|Stained Light Gray Wash|Red Stained|Stained Blue|Stained Light Gray|Faded Earthy Camo|Gray & White Stitching|Leafy Camo 2|Red & White Stitching|Brown Viscose|Ivory Linen|Ivory Viscose|Navy Linen|Blue Jellyfish|Classic Blue Nautical|Coral Nautical|Coral-Light Blue Ombre|Light Teal Nautical|Light Yellow Nautical|Magenta-Teal Ombre|Black & White Pinstripe|Gray Pinstripe|Russet Seersucker|Soft Blue Seersucker|White Nylon|Cyan & Deep Blue|Orange & White|Black Rib Knit|Paisley Pattern|White Pierced Skull|Yellow Smile|Blood Red Skull Stack|LMAO Graffiti|Navy Barbed Wire|Green Gun Pattern|Navy Gun Pattern|Red Gun Pattern|Blue & Purple Geometric|White & Black Geometric|Warm Brown Glitter|Aquamarine Rhinestone|Rich Olive Rhinestone|Almond & Orange Striped|Black & White Striped|Silver Rhinestone|Tiger Print Rhinestone|Blue Plaid|Gray Olive Plaid|Yellow Plaid|Sheer White|Burgundy & Faded Maroon Stripe|Navy & White|Beige & Red|Almond & White|Red & Sandstone|White, Gray & Black|Black & White 2|Cool Gray|Green Brushstroke Camo|Princess Robot Bubblegum|Rose Pink|Strawberry Print|White & Red Trim|Brown & Green Tiger Camo|Ash Gray & White|Dark Olive Camo & White|Ocher|Black & White Floral|Cat Print & Black Lace|Dog Print|Faded Camo|Forest Green Tiger Camo|Green Camo|White Mono|Yellow Leopard Print|Black & Gum|Black, White & Gray|Cool Gray & White|Dark Olive Camo|Forest Print|Indigo Denim|Moss Green Paisley|Pewter & Gum|Snake Graphic|Stained Faded Blue|Black & White Sketch|Black & White Snake Print|Cat Print|Black Weave|Light Gray Weave|Light Tan Weave|Pale Peach & Beige|Slate Gray Weave|White & Gray Sole Detail|Almond, Green & Pink|Black Weathered|Cream Weathered|Cream, Purple & Gold|Stained Gray, Gold & Brown|White, Blue & Red|White, Gray & Light Blue|Blue, Teal & Yellow|Gray, Gold & Brown|Ivory, Cream & Red|Pink, White & Yellow|White, Blue & Yellow|White & Navy Color Block|Black & Almond|Black, White & Orange|White & Black Hearts|White & Leopard Print|White Cat Print|Black & Gum Sole|Gray Moss & Cream|White & Almond|White & Forest Green|White & Taupe|Black & White Suede|Dirty White|Ivory Suede & Gum|Sandstone & Cream|White & Gum Sole|White & Mint|Woodland Camo|Cream & Gray|Stained Cream & Gray|Stained White, Pink & Blue|White, Black & Navy|White, Gray & Red|White & Red Color Block|White, Red & Lilac|Black Gator & White|Black Suede & Gum|Black Suede & White|Dark Brown Suede|Off-White Mono|White & Black Heel Tab|White & Dark Green Heel Tab|White & Gray Heel Tab|White & Green Camo Heel Tab|White & Green Heel Tab|White & Navy Heel Tab|White Gator & Camo Heel Tab|White Leather & Gum|Ivory & Brown Snakeskin|White & Iridescent Heel Tab|White & Light Green Heel Tab|White & Red Heel Tab|White & Tortoiseshell Heel Tab|White & Turquoise Heel Tab|White Gator & Green Heel Tab|Stained Blue Checkered|White & Cream|Denim Paisley|Gray & Silver|Slate Gray & White|Almond & Lime|White & Light Pink|Gray Weave & Orange|Black Alligator|Black Snakeskin|Brown Alligator|White & Light Yellow|Black Mesh & White|Black, Gray & White|Gray & Lime|Pewter & White|White & Gray Blue|White & Faded Red|Gray, White & Red|Navy, Aqua & Pink|White & Gum|Black, Cyan & Silver|Moss, Gray Marble & Black|Oxblood, Sandstone & Pink|Storm Gray, Black & White|White & Yellow|Black, White & Brown|Black, White & Olive|Dusty Blue & White|Dusty Blue, Gray & Pink|Mustard & Brown Speckled|Navy, White & Gray|Orange, Olive & Cream|Sandstone & Ocher|Sandstone Suede|Sandstone, Olive & White|White, Misty Blue & Gray|White, Plum & Red|Black, White & Gray Textured|Sandstone & Dark Red|Sandstone, White & Orange|JoySystem|Black, Gray Camo & Red|Black, White & Red|Brown Camo & Red|Light Blue, Navy & White|Purple & White|White, Black & Beige|Cream, Pale Blue & Navy|White & Fluoro Yellow|Burgundy & White|Dark Snakeskin|Pastel Pink, Black & Orange|White & Lilac|White, Black & Icy Blue|White, Light Teal & Orange|White, Orange & Blue|Rich Blue & White|White, Black & Orange|Navy & Black|Gray, Black & Blue|Gray, Silver & Orange|Ivory, Navy & Ocher|Khaki, Green & Orange|Red, Black & Gray|White, Silver & Gray|Black, Purple & Orange|Cream & Red|White, Gray Blue & Gray|Blue, Gray & Orange|Sandstone, Pink & Red|Storm Gray, Mint & Pink|White, Black & Magenta|Beige Speckled & Black|Black & Gray Digital Camo|Black & Gray Metallic|Gray Weave & Black|Sandstone & Black|Black Leather & Gold|Black Leather & Silver|Brown & White Snakeskin|Brown Leather & Gold|Dark Brown Leather & Silver|Deep Brown & White Leather|Sandstone & Gum|Black Patent|Baby Blue & Cool Gray|Cloudy Gray|Gray & Orange|Gray Mesh Reflective|Icy Blue & Rich Blue|Silver & White|Warm Gray & White|Walnut Suede|The Cheetah Print|Storm Gray & White|Black & Leopard Print|Port Red|Dark Taupe Suede|Black Patent Leather|Dirty Faded Black|Dirty White & Red|Distressed Blue|Distressed Green|Distressed Black & White|Stained Gray, White & Red|Stained White & Black|Sun Bleached Black & White|Charcoal & Navy|Cream & Navy|Forest Green & White|Dark Gray & White|Light Teal & Powder Blue|Gray Patterned|Walnut Patterned|White Patterned|Black & Pink Flaming Skulls|Olive & Taupe|Taupe & Brown|Dark Blue & Orange|Black & Blue Splotches|Cool Gray Alligator|Gray Snakeskin|Green Snakeskin|Seafoam Sharks|Taupe Camo|Vava Voom Print|Light Gray & White|Black Print|Gray & Red|Sun Bleached Cream & Red|Brown & White|Black, Gray & Seafoam Print|Black, Off-White & Red|Brown, Cinnamon & Yellow|Light Yellow, Pink & Beige|Red, White & Blue Metallic|White & Dark Blue|White & Pink-Blue Geometric|White, Black & Cherry Red|Black, Pink & Yellow|Cool Gray, Light Blue & Teal|Cracked Ivory, Brown & Blue|Eclectic Rainbow Patterned|Red-Green Stripes & Marbled|Starry Night Snow Leopard|Blue, Red & Yellow|Eggplant, Yellow & Pink|Gold Stars & Stripes|Off-White, Beige & Red|Cocoa, Off-White & Camo|Dark Gold, Black & Gray|Faded Black, White & Brown|Gray, White & Blue Ombre|Ocher, Off-White & Gray|Off-White & Black|Off-White & Cyan|Off-White, Red & Embossed|Orange, Black & Gray|Two-Tone Green & White|Amber & Orange Speckled Sole|Black & Coral|Brown Blocks, White & Red|Charcoal, Black & Red|Cool Gray, Blue & Pink|Cork, Red & Black|Khaki Camo & Red|Misty Blue, Ivory & Brown|Storm Gray, Red & White|Brown & Gray|Cream & Pink|Cyan, Cream & Orange|Green Camo, Red & Black|Light Pink, Blue & Orange|Rainbow Tiger Print|Retro Rainbow|Silver, Gray & Red|White Criss-Cross & Lime|White, Teal & Lime Green|Chestnut Patent Leather|Dark Blue Leather|Earthy Brown Suede|Rich Olive Leather|Russet Patent Leather|Russet Suede|Black & Cream|Burgundy & Cream|Navy & Cream|Black & White Tag|Multicolor|Distressed Beige|Muted Indigo|Stained Dark Blue|Stained Storm Gray|Stained Yellow|Aqua & Fuchsia Colorblock|Black Neoprene|Stained Gray Heather Melange|Worn White Heather Melange|Stained Light Blue|Sun Bleached Orange|Sun Bleached Red|Weathered Sage Green|Shabby Gray Heather Melange|Navy & White Heather Melange|White Heather Melange & Red|Light Gray Melange & Red|Stained Cream|Stained & Faded Yellow|Faded Gray Heather Melange|Stained Faded Black|Stained Faded Red|Olive Small Text|Sun Bleached Yellow|Stained Black Heather Melange|Stained Ash Gray|Leafy Camo I Love Rednecks|Orange Thrillbilly|Vibrant Red|Teal|Light Gold|Faded White|Cocoa Lace|Dusty Blue Lace|White Ditsy Print|Silver Sequin|Scarlet|Gray Heather & Charcoal|Apricot|Royal Blue|Olive Rhinestone|Light Blue Mesh|Teal-Yellow Ombre|Fuchsia & Black|White & Black Logo|Black & White Trim|White & Black Trim|Black & Red Camo Mesh|Gray Space Dye & Black Logo|Stained Ocher|Stained White|Sky Blue|Neon Green|Light Gold, Blue & Red|Stained Off-White|Rich Blue|Dark Coral|Seafoam Green|Stained Black|Gold Tiger Print|Multicolor Botanical|Black, White & Peach|Burgundy & Blue|Gray & Gold|Orange, Green & Navy|Ripped White|Turquoise|Cyan|Pale Yellow|Black Sunset Ombre|White, Tonight We Funk|White, Warning! Big Booty|Bright Yellow|Black & Neon|White Melange & Magenta|Stained Ivory|Black, Booty Club Lover|White, Shake That Mutha|Navy Gothic Script|Worn White|Stained Gray Moss|Stained Steel Blue|Stained Strawberry|Stained Tangerine|Faded Coral|New Navy|Ocean Blue|Burnt Orange|Light Blue & Light Pink|Aqua & Large Pink Logo|Black & Large White Logo|Black & Large Black Logo|Stained White Heather Melange|White Diamante|Faded Green & Cream|Stained Taupe|Distressed Amber|Rainbow Tie Dye|Light Blue & Purple Ombre|White & Orange Ombre|Black & Foil|White & Foil|Faded Dark Blue|Faded Burgundy & Cream|Stained Icy Blue|Gray & Pink-Orange Ombre|Stained Cool Blue|Celestial Eyeball Design|Cream Lettuce Edge|Dark Coral Lettuce Edge|Gray Melange Lettuce Edge|Hot Pink|Grape|White & Blue Camo|Gray Blue|Faded Sand|Pastel Pink|Ivory & Burgundy|Ivory & Olive|Chocolate & Yellow|Burgundy & Baby Blue|Midnight Blue & Camo|Ivory, Teal & Yellow|Ivory & Cranberry|Midnight Blue & Muted Blue|Faded Navy & Gray|Faded Fuchsia|Faded Strawberry|Faded Tangerine|Gray Melange, Navy & Yellow|Pale Blue Abstract Scales|Blue Fish Camo|Gray Moss Fish Camo|White & Pink Striped|Black & Gold Geo Collar|White & Gold Geo Collar|Faded Black & Red|Light Blue Striped|Pink Striped|Pale Chartreuse Glitter|Red Paisley|White Melange, Red & Navy|Stained Coastal Blue|Stained Faded Gray|Stained Faded Terracotta|Sun-Bleached Terracotta|Mink|Gray Knife Graphic|Mink Knife Graphic|Light Gray Heather Melange 2|Midnight Blue 2|Warm Taupe 2|Faded Black Heather Melange|Faded Raspberry|Creased Off-White|Faded Black Fluoro|Faded Black Fluro|Aqua|Neon Red|Dark Blue Est. 1869|Faded Black Modern Logo|Faded White Heather Melange|Light Yellow Ship Logo|Stained Pink, Blue & Yellow|Stained Pale Aqua|Steel Blue|Chocolate Ditsy Print|White & Red Striped|Faded Charcoal|Stained Pink, Blue & Cream|Black Ceramic|Rose Gold & Blue|White Gold & Sapphire Pave|Rose Gold & Black|White Gold & Emerald Pave|Platinum & Blue|Platinum & White|Titanium & Black|Titanium & Blue|Titanium & Gray|Walnut, Green & Pearl|Walnut, Ivory & Pearl|Blue & White Glass|Green Glass|Mint Green Glass|Red & Brown|Gold & White|Rose Gold & Turquoise Stone|Platinum & Diamond|Platinum & Icy Blue|White Gold & Green|Gold & Sapphire|Steel & Black|Yellow Gold & Green|Brown Leather & Silver|Steel & Opaline Salmon|Platinum & Sapphire|Platinum & Lacquered Blue|Platinum & Lacquered Green|Yellow Gold & Opaline White|Platinum & Lacquered Red|Silver & Black 2|Silver & Red|Bronze|Pink|Gold & Brown Leather|Gold & Chestnut Leather|Gold Chainlink|Gunmetal Chainlink|Platinum Chainlink|Platinum Chainlink 2"

-- [1] Jason, [2] Lucia. A line: name ~ what it covers ~ item and colour number, ...
local PIECES = {
    {
        armor = [[
Body Armor~A~2A434C521,63EEBFA82,A51741F83,CF6B169F4,3CB0712C5,92501C6A6,03FC7FC17,E11D3A038
Motocross Chest Guard~A~C07229A39
]],
        bags = [[
Parachute Bag~P~916416E4B,4E50A4A8C
]],
        bands = [[
Adorn Tied Bandana~H~35D3D400D,7D38E2CDE,2166AB26F,13800F5910
Tied Headband~H~4421709B17
VC Narcos Headband~H~1164235718
]],
        beanies = [[
Alpha Gas Beanie~H~929DAD9319,E5B653C31A
Bigness Slouch Beanie~H~E9EB4C041B
MID Slouch Beanie~H~B355DEDA1C,A1183A5F1D
Slouch Beanie~H~A0EE4A341,8FC917C120,3436E09A21,7C5B810F1E,B719768A1F,DBC1AFB122,FDA3737423
Tall Beanie~H~D43F4B5A1,E64EEF7924
]],
        bodysuits = [[
Net Sleeveless~Y~6ACD0B771
]],
        boots = [[
Ankle Cushion Logger Boots~F~B4C7E2771,D7B6502952,CD803BBD53,E0C83A773,2C8579CA54,E914F2E655,0119A2F356,11FA44B457,FB7797A358,D4D246B159
Chelsea Boots~F~64C3DC1752,732D78EA54,8BABF0625A
Crocodile Work Boots~F~BA5B341F61
Hiking Boots~F~A66D06E41
Hinterland Logger Boots~F~1875CDFB5F,33E084D062,753D0B3863,494FAFAE64
Leather Work Boots~F~8CD5D9151,AB7496526E,7D943A926F,231CF81470,99EFF34971
Lightweight Hiking Boots~F~28179FEC72
Lightweight Tactical Boots~F~C906E1C81,EDD2AB637,0284D4C773
Logger Boots~F~659CEB3E52,5356C6B254,04AADDDD57,2FF8FFF774
Moc Toe Boots~F~58EBB0D575,4A2D135855,257CC9F857,7FB67E6A58
Motocross Boots~F~F4A482A576
Old Leather Work Boots~F~91E08F7577,3C30B7CC78,66A18CAD79,5459E81E7A
]],
        bracelets = [[
Bancroft's Bracelet~K~95955CCB7F
Beaded Bracelet Set~K~3DAB918280,D277AEAF81
Braided Leather Bracelet~K~B149EFBD1,BA89023B61,CCC6A6B682,9F034B3083,E973E01084
Cuban Link Bracelet~K~0CCE72AB7F,C30ADF2585
Heavy Cuban Link Bracelet~K~4BB9CDE88B,554FE1147F,2E3412DD85
Heavy Skull Link Bracelet~K~E0BA88E28C,F2792C5F7F,6F3525D585
Silicone Wristband~K~F93AFC508D,C66896748E,CF02A7E08F
Woven Cord Bracelet~K~4119FE0890,1312A1FA72
]],
        caps = [[
'J' Baseball Cap~H~ED843525D7
Alien Pussycat Cap~H~D8EC3A1DD9
Always Late Cap~H~CD0CAD07DA,2B45FA1DAD,79117DFBDB
Ambrosia Cap~H~B6F9FD15DD
Army Cap~H~2900AE771,954407001E,BE0558827
Bargain Cap~H~0EEF4CC36C,FCA1A828DE,446D37C2D9
Baseball Cap~H~53AFAC6444,31DAE8B7E2,836713CAE4,2CEE69E0E5,62BAD578E6,C8C19DB6E7,0CA46B3687
Big Bucks Cap~H~AEE56E48EA
Brian's Marina Cap~H~507530EDEC
Buck and Bait Cap~H~3F410E85ED,0D0B2A1AEE
CMD+CTRL Cap~H~4C58A5AEEF,E36E53D7F0
Crome Cap~H~BE4A0197F2
Daiquiri Republic Cap~H~B9322D12F7
Delights Cap~H~9909F547F9,FF5E50AAFA
Didier Sachs Cap~H~B825F7B91
Dodos Rising Cap~H~AA0360D41
Don't PMO Cap~H~78E576CBAC,672AD356FC,FAAF7A61F1
Donnie's Cap~H~AAC15CF0D9
Drip Drops Cap~H~5B8E24C790,B6F0DB87FD,495F806A35
Earn Stripes Cap~H~1A65C1C9FE
Eris Basics Cap~H~C1E90B3FFF
Eris Elite Cap~H~E693407F100
Eris Origins Cap~H~F9C9E6EC101,555F1E19102,2EDD5116104,40CFF4FB105
Flying Bravo Cap~H~6C42C237106
FUDO Baseball Cap~H~1ADA87A2109
Gellhorn Raceway Cap~H~920A31D6F1
Heat Baseball Cap~H~BA946B3FAF,46B3C8229B,69FD43CF10B
Hollow Earth Cap~H~3CC001CB6C
Hunting Cap~H~77E9FFD610C
I Got Piped Cap~H~0F14320E1
Island Dreams Cap~H~810FDC3E44,E5B3D3B410E
Keep It A Buck! Cap~H~46ADE77B10F
Key Lento Palms Cap~H~CB17918829
Key Lento Sunset Cap~H~AECF5AB9111
King Gator Cap~H~48CF1E7D112
LC Cycles Cap~H~F2B5A15B1
LC Penetrators Cap~H~517A7834113
LC Swingers Cap~H~C94A8A45107
LC Wrath Cap~H~C34E0712114
Leonida Mermaid Cap~H~04317FA0AE
Lezard Cap~H~3B1182DE116,ACBC3814107
Lines and Hookers Cap~H~1A287233119,C8332F2D11A
LS Corkers Cap~H~6B9EE2D9108
LS Panic Cap~H~A67A544D11B
LS Pounders Cap~H~50F04C46AC
LSP Track Team Cap~H~1F45CE8F11C
McClane Cap~H~2F026D2411D
MID Modern Cap~H~A630830F1,4BFBC724109,36A1613BAD
MID Vintage Cap~H~A6595BDDAC,F605866111E,FFFFB43E11F,E51E3D95120
Millport Cap~H~8985222C121
Mr Enigma x Peewees Cap~H~2EB38AC2122
Mud Club Cap~H~87421B52AC,5871BDC2123
My Rod Cap~H~5E334945EA
OK Jeans Cap~H~BDE80999124
Onguard Cap~H~10EA866F1F,967C18009B,795F7723CC
Palmer Gator Cap~H~10BA3094127
PG Fire Service Cap~H~723FF14A1
PG Raceway Cap~H~606E6E37AC
Phil's Ammu-Nation Cap~H~8A83A8FF1,5C39CC68129
Pollo Diablo Cap~H~9BC0C44F12A
Probe This Cap~H~7C6987F512B
Quickscope Cap~H~3DE288C2FE,70366D69AA
Ranch Cap~H~D69FBA3E12C
Redneck Cap~H~94AF362C12D
Redwood Racing Cap~H~38F0FEDF20,06DF1ABC33
Ripley Baseball Cap~H~E159569D12E
Rod's Racing Cap~H~DB310577130,7166C9D2131
Rusty Anchor Cap~H~5D1A200E132,4629A038122
Sahara Mirage Cap~H~6C4C657712B
Saute Cap~H~5933376F6C
Scorpio Cap~H~138134003E
Shodi Denim Cap~H~3A4EF57C133
Shodi Script Cap~H~AC060920108
Slinger Cap~H~AB90F6899E,61FB2E89134,666A8DA433
Stacks Cap~H~21B4C86B3,D17E27FF73
Stanley Engines Cap~H~83C4954B135
Strapz Cap~H~70734E911,BF293A33F3,8028EDFC35
Stronghold Cap~H~386BCAF7D2
Swallow Baseball Cap~H~2B06E9F36C
Swig Baseball Cap~H~64C75659136
Taco Bomb Cap~H~03800C02137
Tuff Baseball Cap~H~A1D686E087
US Flag Cap~H~DE754447138
VC Flamingos Cap~H~A9AE6F626C
VC Graphic Cap~H~CB509EE61,3575733241
VC Manatees Cap~H~D44B50EEC9
VC Narcos Cap~H~08E5805D13C,D702E03813D,F120B42F13E
VC Stylized Cap~H~6011CF42140,6C7EE144141,422F937E142,1D8893FD143
Vice Beach Cap~H~D037A8BC1,C15A0B01144,57110719B4,92647DBF140,6CB26883145,9C0D1110146,A7E55EEC148,7F3D85E9F3,41BB0AD5149,65E5A4C214A,3AD0CE8D14B
Vice City Leonida Cap~H~4D21479D14C
Vice Vinyl Cap~H~41AE17511
Watson Bay Cap~H~C530998214D
ZIP Baseball Cap~H~FC570C94129
Unnamed 858A9B93~H~858A9B930
]],
        cargos = [[
Hunting Cargos~L~278B48A010C
Kneepad Utility Cargos~L~436606B640,31BD6365159,1915B21615A
Large Pocket Cargos~L~1ECE372615B,8D1213B0152,0D07939915C
Pocket Utility Cargos~L~55202A2AC8,64F1C9CD23
Slim Classic Cargos~L~C44F43F9165,7DCFB6C315F,AEB810C7166,BEEC3933167,D320D998168,8C0ECB757,B74D29BDAA,A482045F163,D637E7CA169,E46F7C3516A,CC0ED34034
Slim Fit Cargos~L~8BCE12E0159,C2087F5416B
Slim Second-Hand Cargos~L~67D9CB1816C,7A3F6FE316D,48508C0616E,E74CC9DC10C,0DC216EA16F
Tactical Cargos~L~AAE07AF07,9E2FF7862F,97EF550E72
]],
        chains = [[
Chunky Curb Chain~N~0EB4140C175
Classic Cuban Chain~N~7394658E7F,1F1E3CA3176,60DEC02385
Classic Curb Chain~N~F454BFE1177,3874B7F77F,572082D285
Fine Curb Chain~N~E48FD9227F,D22EB46085
Rope Chain~N~BEAB64577F,6B0C3D1A176,B17D49FB85
Sovereign Pendant~N~8214C3F77F,9F53559E85
]],
        coveralls = [[
Bath Towel~X~4A19048D33
BDC Hazmat Suit~Z~FE635241D8
Scared Shit Coveralls~Z~6452D4D535
]],
        earrings = [[
Earlobe Huggie Hoops~DCC2298F7~C6AAC15F7F,1106EF81176
Earlobe Studs~DCC2298F7~1C69E1D11AB,0DFB48851AA
Left Beauty Mark Stud~D0F327CC6~C92FF40485
Left Brow Bar~DC003799B~1A21281085,F710E2231AE
Left Brow Hoop~DC003799B~1F6E891F85
Left Helix & Conch Set~D3F69BB8E~51B40FB61AC
Left Mid-Helix Hoops~D3F69BB8E~3F9008031AC,CB615D5F175
Left Upper Lobe Studs~D3F69BB8E~695465D51AC,EB6789E51AA
Medusa Stud~D0F327CC6~81A6318085
Nose & Septum Rings~DDF1E409B~B31EF9E185
Nose Ring~DDF1E409B~514D4B1A7F,D3AEFC5E1AC,01C26B7985
Nose Ring & Stud~DDF1E409B~F7EB8CB61AC,76B9075C85
Nose Stud~DDF1E409B~2BED3F5A85
Right Beauty Mark Stud~D0F327CC6~1A6C485685
Right Brow Bar~D5C2426FA~1CFB234285,906A31091AE
Right Brow Hoop~D5C2426FA~DBF362AB85
Right Flat Star Stud~D93D0787E~D9A991571AC
Right Helix & Flat Set~D93D0787E~2FED94F61AC
Right Helix & Tragus Set~D93D0787E~8875E24C1AC
Right Mid-Helix Hoop~D93D0787E~F10F3F437F
Right Rook Bar~D93D0787E~C0572A5D85
Right Tragus Stud~D93D0787E~86C2D59B85
Septum Ring & Studs~DDF1E409B~0E31CC9F1AA
]],
        faces = [[
Caricature Mask~M~96CA337C1B1
Creepy Man Mask~M~522501281B2
Diving Mask~M~3CA5F7B61B3
Full Respirator~M~0703D6461
Hockey Mask~M~88C335631B5,A4E1DF9B1B6,8ECBB36F1B7,779092FE1B8,7D8410E01B9
Luchador Mask~M~58CCE1811BA
Old Person Mask~M~AC5C6AB01BB
Senator Mask~M~88DA602E1BC
Surgical Mask~M~A5897208F8
]],
        gloves = [[
Mayhem Racing Gloves~U~D63D65491BD
]],
        goggles = [[
Curved Wrap Shades~G~4DE8A2C71,4C299F49144,BA4CFB8E47,A686D4021BE
Hunting Shades~G~31ECA1A21BF
SC Wide Visor Shades~G~806467871C0
Shooting Glasses~G~5028444D1C1,349C8D3612B,4665B0C81C2,63EA6BD11BE
Sports Wrap Shades~G~DAE62ED790,732894D329,C5C8CB1E1C6,5B812DED1C5,A9EECB28D1,CFF0DC8C1C7
Thick Wrap Shades~G~B054F1631C8,EEF96EAB1,DCA6CA061CE,DB8A47D11CF,5DF434AA1C9,F5E17C7F1D0,CFC2D5D6149,8EAB7A221CD
Wide Visor Shades~G~C5A9F2111CE,B80056BE1D3,562A93141C1,6BFFBEBE12B,6ED4C4681D4
Wide Wrap Shades~G~60DA3578144,44977CEF12B,3240D8421D6
Wrap Shades~G~23AB051FAA,F05E9E871D7
]],
        grills = [[
Full Grill Set~J~3FC7A60F1DD,052BB0D01DE,27DAF62E1DF,AD01C06A1E0
Partial Grill Set~J~B29F0BB81E1
]],
        hats = [[
Aimtru Boonie Hat~H~A71F3E5D1
Akedo Bucket Hat~H~02B7F4021E2
Andres' Hat~H~8EE389AC1E3
ARM Boonie Hat~H~594D7B7A7
Bucket Hat~H~36765AA21E4,EF62CC781ED,E801BEE6F4,A6583B441EE,951A98C91EF,A2B0B31518C,4844FE3F1F0,86CCFC2A1EB,252137F81F1,74E7D7801F2
Clive's Bucket Hat~H~DD6FA9721F3
Cowboy Hat~H~1321EB021F4
Genuine Cowboy Hat~H~B7D9347254
Lezard Bucket Hat~H~E99242071F6
Lure & Reel Boonie Hat~H~4B29DF2710B
Raffia Panama Hat~H~ADA0BE941F7,67E3331E1F8,2D127B471F9,9B5319F91FA,89F7F7431FB
Real Dimez Bucket Hat~H~E8E34BF91FC
Three Sheets Hat~H~FB4BE57AC8
VC Stylized Bucket Hat~H~116F9095D8
]],
        helmets = [[
Bicycle Helmet~H~17AF82E7213,62BD9906214,950B7DA187
Final Chapter Biker Helmet~H~247B4D11215
Flight Helmet~H~C117F097216,F0904F87217,D2FD9462218
Motorcycle Half Helmet~H~5E89C115219,28C5D58E21A,0F59A2B621B
Off-Road Motorcycle Helmet~H~DC20DCA01,F6537F602,EA67792D21C,85D3300621D
Open Face Motorcycle Helmet~H~0A8E76B021F,F76CD06D220,EF2BBFEB122
Skate Helmet~H~BDBCCAD31,5F6C8E40AF,4DAEEAC5221
Sport Motorcycle Helmet~H~7948583421A,5C471E32222,0FBC853633
]],
        hoodies = [[
777 Hoodie~T~2468B0C71
Abuse Hoodie~T~A81036B8223
Adorn Pullover Hoodie~T~D94CB09F224,033B8480225
Basic Zipped Hoodie~T~D1D1E5C2166
Bigness Pullover Hoodie~T~F5F369F0227,111B203F9B,E630CA6B228,CB5314AC229
Camnut Hoodie~T~05BBF12E35
Drip Drops Pullover Hoodie~T~57CDBA0E1,AA41DEF9FB,BD9D85B0AD
Flying Bravo Pullover Hoodie~T~57A79A9AAD
Heat Pullover Hoodie~T~AA2E5D6A6F,F31E0D491F,ACBB6284C1,E063E588AD,0C2F23D310B
Heat Zipped Hoodie~T~BE83605BAD,791A799E9B,48AE90F4CC
Hoxxoh Hoodie~T~DAB21D5B1
Key Lento Sunset Hoodie~T~0A829F7568,81F18CED109,B467F345AD,68012ED49B,38C17BF230,86881786B0
MID Dice Pullover Hoodie~T~900C1F57C9,8F771E1922E,7169E1FF22F
MID Logo Pullover Hoodie~T~AB96D66C1,39FEF31E44,9E44BBC8230,70B0E0A1231
Onguard Zipped Hoodie~T~8E63DEE76F,A0BB0395232
Orson Keele Pullover Hoodie~T~8F0D2890B0
Pullover Hoodie~T~2C4957B3AD
Retro Sleeveless Hoodie~T~23CC5454233
Shodi Logo Hoodie~T~DC60C336AD
Shodi Pullover Hoodie~T~EBC361FB166
Strapz Crime City Hoodie~T~DE0CC5221,F327EF58223,CC3F2187F3
]],
        jackets = [[
Adorn Bomber Jacket~O~0C6BC76F237,17EEE6FA238
AES Bomber Jacket~O~CC3304941
Badges Jungle Jacket~O~E84696DE23C
Benefactor Denim Jacket~O~0A9EB1949E
Bigness Bomber Jacket~O~2C6A9BA723D,F5E1AE9623E
Canvas Chore Jacket~O~CF82214915,F1676513241,DF24C08E242,446DA60C72
Collared Bomber Jacket~O~9105E4DC5F,758B2DE7244,9E43009E245,7ED04071246,5A38F743247,2ED4A07B7C
Denim Chore Jacket~O~8BB119A824D,A17A453A9E,5DC83A9BFE,6BCB56A11E9
Distressed Trucker Jacket~O~0803ACAE14E,F61308CD23A,1AB4520F24E
Double Pocket Zip Jacket~O~DD9E98EE24F,89CF71511,5BF895A4C1,EAE0B372198,14D3075A3A
Double Track Baseball Jacket~O~CC915034250
Eris Baseball Jacket~O~6C028F24F1
Eris Basics Bomber Jacket~O~195E9EEAA6,EBA0436EAC
Eris Basics Windbreaker~O~AE054D1C1,33CC5326A6,49AD7EE8AC,2D3ECB91252,17679A5D87,1AA9A667253
Eris Elite Bomber Jacket~O~FDDAE7E31
Eris Elite Windbreaker~O~A1102DB4254,BE9AEE47256,0575767D255
Eris Elite Windbreaker Jacket~O~D2BA9108257
Eris Track Jacket~O~589E9CCE258
Fitted Suit Jacket~O~9519B9921
Flying Bravo Baseball Jacket~O~CAD9C458FB,7E346CAC259
Hinterland Gilet~V~20603C911,4342023425D,590D2DCA72
Jungle Jacket~O~EB8828887,ACAED6BD152,B54B30F425F
Leather Racer Jacket~O~B8D6C42A61
Liberty City Swingers Jacket~O~50266205262,FB75F5A1263
Lightweight Windbreaker~O~EE4F483110C
Long Sleeve Trucker Jacket~O~F8C83F3B267,E8475D709E,227AE72C268,0319131125D,1866CB7C269,D231410A26A,37F7922526B,78F6433725B
Los Santos Pounders Jacket~O~CA535E7A270
Moth Graphic Harrington Jacket~O~15E3FBDA1
Paint Splatter Denim Jacket~O~31757E3925B
Patriot Beer Racing Jacket~O~6659384335
Peaked Lapel Blazer~O~43E838C91,522B554FFF,35AD9C54275,37979FF0F0,6E728DA99B,607CF1F2276,531556EB277
Racing Patches Jacket~O~99874F5F267
Rampageous Trucker Jacket~O~C332A2BD278
Retro Zipped Windbreaker~O~0008A1AE7,F53A8C126C,1BFC1CFF279
San Fierro Disruptors Jacket~O~2BCA649227C
Side Stripe Harrington Jacket~O~5DCC8BAAB4,48A161601ED,27D19FC132
Single Breasted Blazer~O~698FBD4619C,2E9D44081,7486532F2,B718D853280,822F6E81194,FEC167A3281,B9DC5EFA27D,6EFA889C70,2520B5857,5C60A408282,4C22A5E73A,4E5807F7283,AC0C448A284,115B67FE285,C3EF7320286,DD87277F157,C7F57A0C84
Slinger Trucker Jacket~O~DFF45C40F2
Sponsor Racer Jacket~O~B0BAB3F2F1
Stacha Bomber Jacket~O~86A0445F288,0A7A4C11289
US Army Jacket~O~F207AA6028A
Vice City Flamingos Jacket~O~EEDF1EE628C
Vice City Manatees Jacket~O~8D580FE428D,B92B012B28F
Vintage Denim Jacket~O~FC5813FF278
Void Varsity Jacket~O~B06E17EE290
Weathered Racer Jacket~O~EA6CA7591
Weathered Twin Pocket Bomber~O~058C8F696F,2FD6E3FD6C
Wide Collar Trucker Jacket~O~ED802095168,21F60984DE,33B8AD09291,8F35E40214E,7D7C408F24E
Worn Harrington Jacket~O~C9BF0B89DA
]],
        jeans = [[
Distressed Leather Jeans~L~1B3B55D91
Distressed Regular Fit Jeans~L~6FA72E98168,7972422E14E,6E5E2C0A24E,4476C8C814F
Distressed Slim Fit Jeans~L~22E2568E25B
Loose Fit Jeans~L~3D05485D6F,74C337F09E,7D064876DA,8D415A60299,9F58FE8F25D,34C437DB1E9,B2C8256D10D,8F51ED0D278,9998019923A,21D291F829A
Paint Stained Slim Jeans~L~3F4CB8D924E
Paint Stained Straight Jeans~L~665284BD10D,778D273223A
Pre-Loved Slim Fit Jeans~L~E733A197248,C5995E5F278,D54AFDC225B
Pre-Owned Straight Jeans~L~A8CB088129B,955F61AA29C,BA48AB7C29D,2693040F278
Regular Fit Jeans~L~7C0437E2248,69B9934D9E,8B0EE56729E,C287D458168,7BEB37B4DE,A4CF18E7156,D3D076E929F,EDF4AB3510D,B0B330AF14E,183FFC9724E,C5D05A0915D,F1B3B1D333
Regular Fit Patched Jeans~L~56A86D2B10D,69A0931F278
Shabby Slim Fit Jeans~L~46B047A0168,310A1C5423A
Slim Fit Jeans~L~4F1FD997248,2DAAC14C1FF,1BEE720D23A
Slinger Regular Fit Jeans~L~E929A20B267,EC032432109,B6DE39E59E,9982FF2F29F,A320126923B,DA4980BF10D,D0986D5923A,BED5C9D425B
Slinger Slim Fit Jeans~L~DFF47C04267,645234289E,8073E6DD23B,6F30C45710D,D2378A6723A,7E9BB90125B
Slinger Straight Jeans~L~4F02560D267,629B7D3F248,439808F09E,1C90F13723B,0B1BCE4D10D,F9DC2BCE23A,AEB4958024E,0AA9F1B225B
Stained Slim Fit Jeans~L~94D4BA7510D,A322D71125B
Straight Jeans~L~BC71AD8324E
Straight Ripped Jeans~L~93ED5EC62A4
Vintage Straight Jeans~L~873D47A214E,F47BA10123A,06D645B624E
Worn Leather Jeans~L~08E4B12C1,734B85F86F
]],
        jerseys = [[
Baller 68 Jersey~T~4CE70E1D2A6
Barnett 85 Jersey~T~EA679C6C2A7,D209675C122
Bernard 54 Jersey~T~5B0FAA6E2A8
Briggs 49 Jersey~T~3E5B383A142
Carcer City Football Jersey~T~4CDE554C157
Cienfuegos 21 Jersey~T~E042E54628B
Cruz 11 Jersey~T~AF2C26F12A9
Double-P 21 Jersey~T~E03A316D2AA
Ericks 23 Jersey~T~BE0AF06711B
Eris Basketball Jersey~T~543B1DB8B4,8C173BF1122,2F3C502C2AB
Kendricks 55 Baseball Jersey~T~9362E248120
Larios 1 Jersey~T~629D3016F1
Mack Jr. 7 Jersey~T~0F8585852AE,E1458BE513D,A04318DB2A6
Motocross Jersey~T~76151F4876
Narcos Rook 5 Jersey~T~D18394002B0
Pre-Loved Topolski 15 Jersey~T~91BD66D11CF
Richardson 35 Jersey~T~B0C355D82B2
Rivers 9 Jersey~T~FEA0AA442B3
Shodi 1992 Jersey~T~C3B8786A2B4
Topolski 15 Jersey~T~88F3E6281CF
Used Rivers 9 Jersey~T~BEF6C137D8
Velasco 2 Jersey~T~56D63153120
Vice City Flamingos Jersey~T~BC50D47628B,CA91710B2B5
Vice City Manatees Jersey~T~2B3499C11,AC401BCA2B6
Vice City Narcos Jersey~T~7DFEECF41,6F314F592B6
Worn Barnett 85 Jersey~T~F5A52E93142
]],
        joggers = [[
AAA Track Pants~L~9D58B3A01,8F1F172D71
Bigness Popper Joggers~L~0A2F89BC23F,3BEE6D39F1,D78A24722B8
Classic Joggers~L~239BE3CC1,2F4017A86F,3DF2B50D1F,F3C33AF12B9,9D6273EBC1,BD4DF054AD,4F39C8789B,9853E9DE232
Cuffed Joggers~L~918988BB1
Cuffed Sweatpants~L~3177DB2B166,3F2A326A2BB
Drip Drops Track Pants~L~C626853B2BC,0100FAEFFB,D46421B6AD
Eris Basics Track Pants~L~FE95E8C42BF
Eris Elite Track Pants~L~15D897352C0
Eris Origins Track Pants~L~C8EAFE73102,238232882C1
Flying Bravo Sweatpants~L~70A2C3A5AD
LC Penetrators Sweatpants~L~B08B8B4B90
Liberty City Wrath Track Pants~L~ECAE0CB1AD
Overthot Track Pants~L~F2BA5E62AF
Quarters Sweatpants~L~6DF8CFE7B0
Side Stripe Joggers~L~73D9DF832C7,61C03B50AC,95E123B52C8
Side Stripe Track Pants~L~7DE11499AC,F02BF92D2C9,8BB5B0422CA,E25E5D922CB
Vintage Popper Joggers~L~0E041161219,D2F61B4A2D2,25C540E72D3,01B8F8CF2D4
]],
        leggings = [[
Eris Basics Leggings~L~569D8C0EAC
Eris Elite Leggings~L~8C207713A8,AFA93E24AA
Eris Origins Leggings~L~79CDD26EA9,44DBE88B3F
]],
        pants = [[
Drawstring Chinos~L~A39C3BEA1,4AB20B332DA,3F1E741490,A6F343B82DB,7CFBEFC61EF,1F69B4A332,588726DD2DC,70B3D73633,84EE7E8B2DD
Hinterland Logger Pants~L~33E696891,0DA64A0525D,58015EBE72
Liberty City Swingers Pants~L~F2038834107
Loose Linen Pants~L~2BDB91911,C6D127E827D,3A8AAEEF2E8,553B6450C1,B0C39BAB2E9,477948CC9B,9050DA7A3A,BE01B627276,9F06F7E6277
Los Santos Pounders Pants~L~386EB6C41
Motocross Pants~L~12C9497076
Slim Stretch Chinos~L~7F78BCDD1,820C4204166,ECDC9233C1,51E161AB3A,3F303C49157
Utility Pants~L~6DDA00E072
Weathered Utility Pants~L~5C33DEB0166,66C9F3DCEA,7F99A45F72
Unnamed 0E4CE3C3~L~0E4CE3C3281
Unnamed 3266B406~L~3266B406109
Unnamed 40A55083~L~40A55083286
Unnamed 51A9C1BE~L~51A9C1BE1
Unnamed 5EB98CAF~L~5EB98CAF70
Unnamed 62D46413~L~62D464131
Unnamed 6DCB9FCF~L~6DCB9FCF3A
Unnamed 7E50CBDD~L~7E50CBDD157
Unnamed 8E52BB0F~L~8E52BB0FFF
Unnamed A6FB1D31~L~A6FB1D31283
Unnamed AA791C1D~L~AA791C1D84
Unnamed B540B9BC~L~B540B9BC282
Unnamed B8C5B8B6~L~B8C5B8B6194
Unnamed E3908E4B~L~E3908E4B7
Unnamed EFCFAED9~L~EFCFAED91
Unnamed F1C72AB8~L~F1C72AB81
Unnamed FCA9407C~L~FCA9407C280
Unnamed FD894A4C~L~FD894A4C285
]],
        phones = [[
Clef Earbuds~E~4389A18C1,E2A45FC7116,946EC35D13F,8F1038A035,5D49550B33,672D68D345
Clef Headphones~E~DE6DE3101,397E1933116,AC1F7E7413F,6CE9800935,D0B5479F33,9BDFDDF545
Topolski 15 Jersey~E~A4D436FA2AD
]],
        rings = [[
Lion Signet Ring~I~252E869B7F,386CAD1785
Signet Ring~I~476DA3C37F,38B3064E85
]],
        sandals = [[
Basic Slides~F~7A64625A2EA,119490C02EB,6E2149D42EC
Bocadillos Flip Flops~F~AA78111C1B3
Classic Foam Slides~F~4B2AFBBAEF,DA0BE303FE
Cutout Thick Strap Sandals~F~6A4FCD112F0,9D60B33252,E697C6972F1,1D3A32E767,0ED296182F2,460204762F3,41B4FBDC58,78C86A022F4
Double Strap Sandals~F~F5EEC33C2F5,69652A2752,082967B123D,7BA2CEA22F4
Eris Basics Slides~F~D8538B132F6,0E0CF6851,A3E335572FB,D9C68BA92FC,3616C698AC,B0EABC2A52,E9C82DFC2F7,EB042E242F8,FC2A50702FD,9266125D2FE,B5A158D32FF,FB01506E87
Espadrilles~F~1177C931301,24D56FEC302,6BA0FD82303,4AEABC2E304,545DCDEC305,02242A8A306,F5911164307,391C1891308
Multi Buckle Sandals~F~58FDF22C52,0D755B1C5F,E6C30DB8313,44C0C9B223D,327FA530314,FAEA3606315,1F3FFEB160
Orson Keele Slides~F~0E70F4FD35
Santo Capra Slides~F~18350895BE
Skinny Thong Flip Flops~F~D914F5F131C,3DA8A70F2A,7E7D48BC326,BC913CEA31D,11003C99166,6830FABF3E,D962DE8570,F9349E1C6C,C6FACA21327,7F8342CB31E,A191EEE0F8,D9386E9C31F,8A6EC09A41,ADE19F87320,93682317328,6F540A6530,BCAAB581149,AA469855322,E83B7C36157,E39F836A329,076F3A9133
Slab Skinny Thong Flip Flops~F~46BBD13D1,6225881032A,75142DED32B,578D72E03,9068E49632C,570E59DA128
Slab Slides~F~498C80AB330,4478610B331,5BE72560332
Thick Band Slides~F~83707EFF1,29ADCB7B2ED,151EA25D34
Thick Strap Sandals~F~12CA58ED335,B8A4248E27A,8104B5641,B27298FF239,A9DE870322E,F921A8FC6C,6F3811CB336,34719F9FAA,EE5C9012337,92EE591F338,9E2F73192F,6A658C14339,EAC40C4133A,4757456A33B,248BFC7033C,3A2EA7B933D,559DE1F733E
Vice City Narcos Flip Flops~F~A04EFCCA33F
]],
        scarves = [[
Adorn Bandana~M~D51BD063D,82E3ABA0E,A7407459F,74AA0F2D10
Ahol Bandana~M~89A13917345
Bandana~M~EA6079B8346,8BBBBC6C347,E8FFF6CB348,B751136E349,DB1EDB0934A,B7F214DC34B
Dodos Rising Bandana~M~A1306755B4
Face Wrap~M~33E4313834C
Guardia Neck Gaiter~M~AF70107C34E
Marcus Blake Bandana~M~C736349834F,E29AEB61350
Neck Gaiter~M~0EFB4F91351,75549C461,7F47B02C15B,6412F9C3352,1839620D152,8CDECB5AD2
Reel Neck Gaiter~M~F368DD9A353,1C06834B355
]],
        shades = [[
Browline Shades~G~614A7A581,CC94550E1D8,F232AD1B358,7AE331AD1CC
Classic Aviators~G~063F058E35B,8701871135C,7386601B35D
Donnie's Aviators~G~4ACC38EE35E
Double Bar Aviators~G~C4E3A6C835F,E6F27FC5360,0DBC2704361,30860462362,106C653935E,77A1129735C,F9F575BD363
Fishing Shades~G~1EB934941CE,A24B99CB12B,0225C215368
Flat Top Aviators~G~054D96662E,17E8BB9C36B
Fun Cat Eye Shades~G~79C568CA90,1674222536C,68A04680113
Navigators~G~FE1933F1144,E8C0093F12B,83A43EFD3,13445E47360,6DF913A736D,A74E8B90364,94525FE236E
Oval Detail Shades~G~AE6097311CE,06E4C83837B,BD16349CBE,603A7AE236A,E3B001CFB4,19DF6E2D37C,F661A7321C0,DC95739A116
Pilot Aviators~G~DA2B891C37F
Raul's Sunglasses~G~59296F7A1C1
Raver Shades~G~92DC0D23380
Rectangle Aviators~G~42A355361CE,65271A3D37B,77E9BFC2381
Rectangle Shades~G~FCDEBB381CE,0F756065382,E0B83B9A383,E2E45B33384,C2587B78385,96206DBD47,AA78E9E0142
Rimless Metal Shades~G~CEE6F64D386,81B55BE3387,5D0F9298388,7346BF061BE
Round Half-Rim Shades~G~76F4540D36A,0908AFB838B,B3721C1738C
Round Shades~G~872C13321,3AB3994D35F,7B2DDDC738D,A413AF9238E,5EEF21E238F,BD5F6229390,4F99069E47,AE86C478391
Shield Aviators~G~67BE753A396,388F96DD1DC,8DEC41951CC
Slab Square Shades~G~1FA1036B1,F854B4D31D8,2DEEA006144,C0A1D3CE397
Square Navigators~G~459978A539D,52D292B335E,362FD96E39B,47F27CF336E
Square Shades~G~D69960B01C8,3E2AB6EF1,7CA3BC3FF9,7034990D1C1,5724E6EA39E,45C144463BA,D024F2D439F,14D06DCA3BB,E0ABAE691C9,FAC6305A3A0,31C3A7B43A1,7A77C77B3A2,655F27593BC,C4C0C2243A3,51A165AE3A4,4E8ED25E3BD,530482A43BE,0BDBD0593BF,BB56AF503C0,A9AC0BFB3C1,C9E088823A5,834B74FF375,3F98DBCD1C0,3409BAA03A7,A65612FF395,8779D1EB3A8,F03019023A9,9537EE9B3AA,78BB35A23AB,7BA8DFEE3AC,B561AD8E3AD,51A775DB3AE,1F7603193AF,A5E39E523B0,B2D0382B3B1,A5CE0E673B2,020EBCBF3B3,83054A36149,971F710A3B4,D674658B3B5,6B0218FC3B7,4A07583737A,826D3D7E3C2,D402EAD045,390039D41CD,41E3D6543B9
Square Thick Rim Shades~G~150F9ED93C3,7A9E69F53C4,4ACB8A503C5,A801C4BF3C6
Thick Retro Shades~G~AEC558F33C7
Thick Square Shades~G~27E1447C3C8,43247B023B5,1F3DB3353C9
US Flag Aviators~G~7C847A2B3CC
Verdant Shades~G~70E89F9D3CD
VR Headset~G~6735036833
]],
        shirts = [[
Classic Fit Shirt~T~29BB85EE9E,15DAD4DC10D
Crochet Long Sleeve Shirt~T~FF3009F03CF,76D371B13D0,30DAED4545
Cuban Shirt~T~7B3A04FB3D1,82EC912919C,BE0ACC743D2,6C7B677E4D,12CBEF053D3,320F320B95,9D56053B281,27B29C323D4,CC1568893D5,8FD72E353A1,692A9F4D3D6,F7387CFA18D,FC93C2953D7,A4DD177D3D8,868DDD7B15,443751DB3D9,3B8E026D3DA,E16651563DB,B2DEB3803C,A8B9A1D23DC,A08B8A823DD,23D49596266,7FE44D8C3DE
De'Luge Resort Shirt~T~E3E1FF3C3E1,C9DDCB2C3E2,B01B97A83E3,43D9C3413E4
Diamond Stripe Shirt~T~AF9C28A3AC,640D11863E5,7A7E3E683E6
Didier Sachs Cuban Shirt~T~D39BB5C13E7
Distressed Denim Shirt~T~4A78036C299,245E37353E8,CB46850714E,2E954BA323A
Ferruccio Tucci Cuban Shirt~T~F767B83D182
Ferruccio Tucci Satin Shirt~T~8DA048B548
Flannel Shirt~T~C0ED168F3E9,EE32F11A3EA,D8F191813EB,E46FDD943EC
Hawaiian Shirt~T~E634DC463FA,854A5AC43FB,95B520E03FC,661296B53FD,714171853FE,C1B815F13FF,2DCAC8A0400,01054C8C401,043F3284402,F64F7C7B403,09F7A3CF404,7137B2CF405,755C3548406,538D39BD407,AF376E4C408,3D388D10409,C3A651DB40A,1834442A3F0,2039327940B,6E22249040C,CBAD5EE93F5,ADADD0D140D,4D54EB063F6,54DDB8BE3F7,ACB3A3F640E,B3E1300D40F,6302D508410,1BBD475A411,C2C0155D412,D47238C1413,7FD2CA35414,EB51A0A5415
Japan Graphic Shirt~T~63A017A01A4
Linen Long Sleeve Shirt~T~1476347C416,6874DC78417
Long Sleeve Cuban Shirt~T~20FDC5FF1,8130866B68,E5D9CFBCDC,CF0AA21A128,47B41AF7CB,F4AFF40433
Loose Fit~T~B4A7888A0,7AA07ADB1
Loose Short Sleeve Shirt~T~C09D3CCA266
MID Energy Short Sleeve Shirt~T~4DFC554641B,960AE56241C,5C4EF1EB41D
Military Shirt~T~9319F3EAF0
Old Flannel Shirt~T~A79763E40,8D98AFDF41E,9CD24E5A41F,1FC35272420,7B4B0B44421,795587613EB
Quarter Zip Tactical Shirt~T~3C8B6AFF5,2EB4CF52AA,C8F303D042E
Rib Knit Buttoned Shirt~T~3001EE8CC1,1AABC3E0CB,AE266AD327B
Short Sleeve Shirt~T~5922EECB42F,3FF8BCDF1,14F5B874430,1E33795590,30512D97431,6DB097E6432,52C41B2B433,AD8BA80E434,46F84A76F5,F622A7D43A,D86F6DCE32,FB36335B33
Slim Fit Long Sleeve Shirt~T~0D778A04435,6EBEC92D1,BC75E8022,0C2BC926436,34CC5BA9281,3B48E5A6437,2A37402B438,735AD275DC,AEED4CF1439,2A05431F43A,FFBEEE939B,48FC811143B,81E072D843C,75785A0843D,1DEDADEC33,7D39AB34158
Stacha Short Sleeve Shirt~T~F32D1FA943E,06C0C6D01FD,14F7633D1FF,BA1D2D8A43F
Twin Pocket Denim Shirt~T~3ED7EC28133
Twin Pocket Plaid Shirt~T~264F9430443,97C1F723444,F58DD995445,AB349E08446
Vintage Alpha Gas Shirt~T~3542D20068
Worn Checked Shirt~T~8A8C020B44B,BCCCE68C44C,40E1EEB444D,5548978544E,630A330844F
Worn Twin Pocket Shirt~T~05CE7A16450,18151EA3451,BA043BA7452
]],
        shorts = [[
777 Shorts~L~FD8E278A1A2
Adorn Shorts~L~778E9A99456,86A2DF13457
Ahol Shorts~L~6195EF98AC
Baggy Board Shorts~L~0D7BED20458
Baggy Cargo Shorts~L~EE324574459,0E0D044945A,D74B96C7245,7C4A60BE3E,3407BC52EF,DC70A1F145B,4914FB3845C,DACE9EAD45D,4518F260D2,20E529F9128,761E546A45E,A7A8387D45F,620C3DEC157,32C1CDB284
Baggy Denim Shorts~L~14E7D4CD7,FBC0227E6C,2722F943460
Basketball Shorts~L~4FDB59CF1,EB346EDF9B
Bigness Shorts~L~56557E79464,E0BD1F7F465,649A1AFE466,B39BC53D467
Classic Swim Shorts~L~70A8F8654D,B3D7869D3FE,C609AB01469,A36BE5C6409,913E416B40B
Classic Track Shorts~L~0EF6493246A,0F7D70251F,BBC98A9EAD,40950AC39B,05CA370E46B,304B0C0F46C,F40D939546D
Color Block Swim Shorts~L~FF13153746E,0D3CB18A46F
Denim Utility Cutoffs~L~C019B5A0134,D9DAE92216A,91E0D92F23A
Drawstring Shorts~L~CD46F4C93D3,BF94D9653DD
Eris Basics Shorts~L~1D82C0DFAC,CF50A47C474,AA5D5A8A475
Eris Basics Sports Shorts~L~711EBC421
Eris Basics Track Shorts~L~5FE979FD476,F30E2038477,E5BF859B478
Eris Elite Shorts~L~2546D5D7479,5BE0C30A47A
Eris Elite Track Shorts~L~0691474E257
Eris Origins Shorts~L~10B22CAE47B,FE7D8845105
Eris Swim Shorts~L~635F2675236
Eris Track Shorts~L~042FC61B1
Flat Pocket Cotton Cargos~L~E35658F447C,16F9C03A47D,FA7C816B267,4EE1300CDA,44F21C2E152,FA5E870447E,2BCE640E47F
Gill Joy Baggy Board Shorts~L~C04B24AA480,0211D64C35
Gill Joy Swim Shorts~L~5DDED85F481
Heat Classic Track Shorts~L~B735A8981,5173DD12AF,3B4DB0C69B,2D21146D10B
Hinterland Flat Pocket Cargos~L~3B8789511,4C5E2AFE25D,C0D193EB3A
Island Dreams Swim Shorts~L~EBA2783544,FA7795E745
LC Penetrators Shorts~L~9130B4782B2
Los Santos Panic Shorts~L~C07212FA11B
Lounge Shorts~L~2E5B09231,452036ADC9,4B3BC2E422E,98200E4644,7CAE5763230,89D3F1AEAD,8B58422C231
Mid Thigh Swim Shorts~L~2F92B95F3D1,DEEE9478488,03205CDB4D,96178BE5B7,591711D921,BC66CFB1489,8B4E776F48A,59CC8DD23A1,3922492A432,84CDE3A03D6,CA966C1415,2BE6AFC348B,7D5954EB3D9,ECB6300748C,4539EA1F48D,6EC63D37BA
Mud Club Swim Shorts~L~87DDEF721,70BBC12E48E
Old Denim Cutoffs~L~9B3E83BC267,5FB88540248,7407354E9E,D8DEFEFC48F,7C1945723E8,61FE913D23B,AA5321E516A,2D67E8C4157,A972E0DC47F
Pre-Owned Basketball Shorts~L~CEAF2F74492
Regular Cargo Shorts~L~88F036591,683E9B0A1E,4C5A3D1A16E,D71652AC495,68177494496,9B155A8F497
Ripley Mid Thigh Swim Shorts~L~C46F2C9B498
Ripstop Cargo Shorts~L~F06DC5BF159,E9AFBB8FFB,FBD65FDCAA
Santo Capra Swim Shorts~L~F39224682A0
Santo Capra Track Shorts~L~EDD918F61
Saute Shorts~L~CBC643EF15D
Short Swim Shorts~L~166DC9863D1,03E5A4764D,6068DD7B3A1,6A0EF0C715,6F407B223D9
Slim Fit Chino Shorts~L~516D93F7C8,9FC02B231,BC87E4CE2DA,77F9610E3E1,8A3F05994A1,BB5AE258109,8E75888E30A,0B7408013E2,1DECACF24A2,76BA5E904A3,8243F0474A4,2E8F4E373A,59119DE343C
Slinger Cutoffs~L~09C6DB23248,98AAF8F19E,2E33240316A
Split Hem Swim Shorts~L~9240483E26,0560FD494A5,D787D2C84A6,EDC5FF444A7,F46E8C9D4A8,D5593EFA4A9,299574164AA,022028002E,AF0A01D14AB
Stacha Shorts~L~281621FBBE,E06312964AC,A55AA8BB4AD
Tactical Cargo Cutoffs~L~8C73A9E81E
THIS/THAT Swim Shorts~L~26C92478270,114EF9384AE,981906CE4AF,A5EAA2714B0
Vice City Narcos Shorts~L~47D51AF31,38354FA44B1,6D8E66652B6,AEA719D313D,00AB552314B,A90CDD6513E
]],
        ski = [[
1 Hole Ski Mask~M~E05B6C784B3,AAC3D1574B7,E8317C281F,3D3E0B994B8,6EBE21F14B9,1BCDE2444B4
3 Hole Ski Mask~M~FF542E8D4BA,4615BC1342,EE948D0E4BB,1113520B4BC
Ahol Ski Mask~M~EFA389F02FC
Bigness Ski Mask~M~BAE1218834
Hoxxoh Ski Mask~M~BD62256EAC
Marcus Blake Ski Mask~M~E5ED76804BD,B9371D144BE
]],
        sneakers = [[
Aged Eris Rook 1 High~F~32EDDEE14CB
Basic Cross Trainers~F~C736956B4CC,BF3BB6601,AF70594A33
Basketball Low Tops~F~8CDE9F61AC,A85F8CF122A,ED0BC2D84CF
Canvas High Tops~F~3DBB2BBA4D7,37579EFF22E,E17B74584D1,5A5B6506109,0B6FC720167,06EB3F376C,EFBE10DD27F
Canvas Low Tops~F~3EC9295430C,F145D7D34D8,0B0B8B5EAC,E27EBA454D0,19D628F3109,D4B01EA811E,5986295A4D9,6317BB7D1E,A8A7469B4DA,35E0E10887
Canvas Slip-Ons~F~9BC2FFFE4E3,2C8D2D5EAC,A4CC9CE1341,4CD26BC24E4,6D47ACAC4E5,D9E687404E6,8144D5CE4DD,06B160D515A,D26678144E7,FD3A4DE74E8,C38EDB6B4E9,29789B6B4EA,AF11B16B4EB,5F1190404EC
Classic Athletic Shoes~F~4AAF48724F6,1E27F91D1CF,B3DE9AD34F7,C1EDB6F14F8,5A5D67CE4F9,026C34A54FA,E6187F46122,E12F86FF4FB,7CB72C814FC
Classic High Tops~F~54C3D591503,6B06023D4E3,FBD240F4504,E82E99AD87,EE69A6232E3,7EBB29A7120
Classic Low Tops~F~392798CB508,8E714349509,5CBADFF134E,7260C7BB50A,4A5B3B3287,8EF0445B50B,A031E6CA50C
Classic Running Shoes~F~6ADCBAD2517,3CD1CD5A518
Classic Running Sneakers~F~646D7833120,00DCA71C519
Classic Sneakers~F~536745A051A
Classic Tennis Shoes~F~D78EA0CAAC,77A3621951B,2DE0CE95310,BB54FE866B,33B9D94351C,26EA3FA451D,4287F6DF51E,B132D41351F,F84CE26685,CD648C7687,EC034AD3520,E080B3CE521,19CAA665522,151F9BEF523,4F6A90A4524,76055CA9525,EAD0474D526,593A2547527,468A56004E1
Cross Trainers~F~F62DFD8B1CF,F91F036D22A
Cushioned High Tops~F~4425FBDB4DD,C79982C01E,6170B67042D,C164F657532,FDE9EF6015D,ABFCCB87533,196DA66B72
Cushioned Mesh Runners~F~2DE9EE0F534,EB7A6A096B,6419AD6390,9660BEF73BC,7282F7403E,4110145B27F,CDC507DE122
Cushioned Runners~F~6492DB60536
Double Monk Strap Shoes~F~4E907D031,60D0A183537,D1A88339538,C00A5FF5539,727044C261,85BB6B586F
DWNPLY x Eris High Tops~F~3499E239BE
Eris Cross Trainers~F~4936A023B4,40038DBDAC,E84E5E504D0,BB0DC30953B,6DC169386B,2D0167B553C,F2BC732C7,1B91C4D653D,153A382753E,1D93CC562E3,3F90104A53F
Eris Origins Classic Sneakers~F~0A233319543
Eris Rise Low~F~5A932D17544,AB96CF01549,84F287A14E4,48F189D454A,60C5BBF054B,B260DF2554C,11FC1BEA545,A8354E2654D,B2AD631654E,142A236654F,6F385661546,4B639484108,3695EAE1550,08FE0FB2551,BE52F479552,B6B66560547,D3B2C802122,99D82B84553,64294363554
Eris Rise Low Basics~F~F08ADC2CA5,85048521A6,934A21ACA7,2922CD5787
Eris Rise Low Customs~F~4FE79D84555,131223DA556,E373449D557
Eris Rise Low Elite~F~04AD046C559
Eris Rise Low Origins~F~376B69E833
Eris Rook 1 High~F~B54EE74D1CF,2CAFD27117D,72AFE210AC,44F2069555A,09C1903155B,0B6F8FF122A,93C59D7B541,D638257755C,A1133816542,4003FCB53B0,D8B9AE224B2,C7000AAF55D,A38843C055E
Eris Rook 1 High Basics~F~5A572A9BA5,25D54198A6,A7AFC54FA7,4C0B8E0487
Eris Rook 1 High Customs~F~3C14728E562,B0AADA65558,51BF1C8F53E,547121F387
Eris Rook 1 High Elite~F~00A7773D1
Eris Rook 1 High Origins~F~7EDAF3A233
Eris Strife 360~F~E3520C51182,F25FA944E5,1FE5044E568,918C68C3569
Eris Strife 360 Basics~F~16ABF1DCA5,D22DE8DDA6,0CDDDE40A7,A177877587
Eris Strife 360 Elite~F~4E23E0CB1,370F33CA56A
Eris Strife 360 Origins~F~BB3ABAFB33
Eris Strife 90~F~10D5975B6B,6B41CC3256B,EC184DDD56C,F77EE14A56D,1993A8D756E,5CB1ABB256F,F5CA614187,3F0F73CE570
Eris Strife 90 Customs~F~E28A3AC1574,344A5E44575,94DC9F6B576
Eris Strife 90 Scribble~F~09FF064E55A
Eris x Lobsta High Tops~F~C46081C833
Eris x VC Narcos High Tops~F~C28B7E2613E
Heat Cushioned Runners~F~09050A5E578,FC380AAC579,DDBFCE9457A,7B446EDB6B,D25736E757B,C50E1C5532,1FCCD1D557C,68B049BB87
Horsebit Loafers~F~11EB277E57D,115CF66757E,210438F85F,7D92721357F,9C923016580,E0C645355A,C3CC5B3B581,0FCA1684582
Le Chien High Tops~F~C53253B115,7349129B87,12146D784E1
Leather Oxfords~F~AA3D323F584
Leather Sneakers~F~ED1C208233
Low Top Skate Shoes~F~CAA4B8694E3,A704F12250D,BCB21C846B,993B558F22B,321F075858C
Maleek Rivers Runners~F~63648C7458D
MID Canvas High Tops~F~6B85BEC658E
MID Mascot Canvas Low Tops~F~022987C72E8
Modern Classic High Tops~F~6A0D350C590
Penny Loafers~F~C692841252,D7E126AF54,EB404D6D591,FAB4EC5A2F4
Retro Baseball Low Tops~F~6F5045B8593,7DD7E2C7594,50631714595,BE3372B3596
Retro Canvas Low Tops~F~A3EF04E0597,304A5503598,229C39A7599,0ED5121959A
Running Sneakers~F~DE09825D59B,35C9B1DC59C,51C069C9111,4780554959D
Santo Capra Cushioned Runners~F~78E5EA261
Santo Capra Low Tops~F~4D2DA000AC
Second-Hand Classic Sneakers~F~450D2A5859F
Sessanta Nove High Tops~F~B6DBB7045A0
Slab Cushioned High Tops~F~ACE9CE5D5A3
Suede & Net Sneakers~F~20E1092B5A4,89E3DB5F5A5
Suede Sneakers~F~654612241,7B093DAA4D1
The Chamber High Tops~F~BAA06FDC1
Tiger Graphic High Tops~F~85C7B7985A6
Ugglies~F~0F1B79DC165,C7D1EB4A27A,555506525A7,41093AD31A2,AAA630F35A8,5D75F3AC16E,B9E94F79E2,4F3057214E7,00C8DD37AA,65F1A79F5A9,6422A3ED5AA,9C3A941C84
Vintage Canvas Low Tops~F~32BADBC0AC,3CE7F01A5B0,278F44655B1
Weathered Canvas High Tops~F~5F02AF5BAC,C08831525B2,FD416BDA33
Weathered Eris Rise Low~F~B656FEEE5B3,6D2B6C985B4,92BA37B55B5,06679F2E42D,1027B2AE5B6,8096936E5B7,A3E85A11CD,E202D6655B8,AE50D8F55B9,34957B895BA
Weathered Eris Rook 1 High~F~AD12EC691CF,9B3F48C255A,389A6BD25C1,1AD930505C2,713CDD16135,DB1930CD5C3,7F7F799B5C4,316FDD792A6,A8E2CC611CD
Weathered Eris Strife 90~F~D6811F535D8,BCC16BD45D9,B21356785DA,E250BCA25DB,ED42CCD25DC,859C833B5DD,D007180F5DE,C8F0042D5DF,1B18A8815E0,E274BCE65E1
Wingtip Brogues~F~46CEFAEC52,F2180BBE592,08D7FE0355,83D4F3FB5E2,386C5E275E3,9DEEA82E57,90000C515E4,67C03BEE5E5,3D4BE20E5E6,758357585E7,E662B91933E
Woven Leather Slip-Ons~F~9C4880C9C1
]],
        socks = [[
Plain Sports Socks~S~00663C841,1CD3F55F33
]],
        sweats = [[
Adorn Zip Neck Sweater~T~7B8E374A5E8,56606CEF5E9,8ED95DE05EA
Ahol Sweatshirt~T~EED088B0AC,20836C155EB,35C414665EC
Army Sweatshirt~T~A8CD0D66AD
Basic Sweatshirt~T~2D08F921CD
Copperheads Sweatshirt~T~5842303F5ED
Crash Out Cartel Sweatshirt~T~00CF3D691A2,1C23F4125EE,5287E0D933
Crew Neck Sweatshirt~T~DD0039B9495,E2D6E4B6235
Drip Drops Graphic Sweatshirt~T~6135EB459B
Drip Drops Locals Sweatshirt~T~FCD5A28AAD,1A1EDD1C33
Eris Basics Sweatshirt~T~EEB106415F2
Eris Elite Sweatshirt~T~43F5B0C55F3
Eris Origins Sweatshirt~T~35BF14582C1
Fl.Mingo Sweatshirt~T~FD0FA52E223
Heat Zip Neck Sweater~T~C4E9C9F89B,0A7953EE10B
Holey Sweatshirt~T~4A4C94545F4
Key Lento Shark Sweatshirt~T~0140023868,2815CFE329,DEC97A83AD,F34A664D41,1157A26730,35C46B40B0
Knitted V Neck Sweater~T~5669E5DB1,E83B098F166,412B3B5E33A,8C27D15633
Ocean Beach Graphic Sweatshirt~T~B5AB9437AD
Old Flying Bravo Sweatshirt~T~D7BE3321B0
Onguard Fleece Sweatshirt~T~DBC5A314AD,6E64A0AA9B,B77C13BAB0
Pre-Loved Sweatshirt~T~F3C18693AD,1F6D5DEA5F9
Quarters Sweatshirt~T~F39ACEFC1F,054F27965FB,DD2EC10C5FC
Retro Crevis Sweatshirt~T~E9FBD2905FE
Retro Sprunk Sweatshirt~T~0186221C5FF
Rockford Hills Sweatshirt~T~488790C6131
Santo Capra Zipped Sweatshirt~T~5B9B6240182
Second-Hand Sweatshirt~T~33BA6DB21F,23C0CDBF601,1818B66F602
Slinger Sweatshirt~T~600B2B421,2037F9F4AD,9109A50FCD
Stained Army Sweatshirt~T~0F4CC9F43A,A43BAEFC603
The FIB Did It Sweatshirt~T~A1D770134D1
THIS/THAT Zip Neck Sweater~T~9F697EF81,A0C081AEFB,8CFEDA2310B,B2722511B0
Vespucci University Sweatshirt~T~37BB6F32606
Vice City Graphic Sweatshirt~T~9475D5501F,A366732DAD,B0EE8E4533
Vice Vinyl Sweatshirt~T~9220D0A21
]],
        swim = [[
Meat Shield Briefs~L~8211522F135
Unnamed 64D617B9~L~64D617B9135
Unnamed 71A6B15A~L~71A6B15A135
]],
        tanks = [[
247 Chuggernaut Tank~T~3844816A33
247 Emblem Tank~T~2A7DE5DD33
247 Graphic Tank~T~CC803476109
247 Logo Tank~T~7562FF06C9
247 Retro Emblem Tank~T~73A4F82AC9
247 Road Sign Tank~T~5F24D28AD8,0DD22C8633
247 Truck Tank~T~1BA1C82533
Ajax Gym Tank~T~E2690A5CAD,18A076CA60A
Ammotional Support Tank~T~9980BF00C8,ECB965547,BED309A09B
Atomik Tank~T~86BAD455171
Baldur Tires Tank~T~DF8449CA60B
Bargain Crew Neck Tank~T~9B56FD8DD3,F344AC136C,3EF743772BA
Basic Ringer Tank~T~6BE78B0233
CMD+CTRL Smoking Barrels Tank~T~D628B7131,C47613AE611
Contrast Ringer Tank~T~39F52873AC,683EA5C5612,0051BC8C122
Couture Criminali Tank~T~98F34EB21
Crochet Tank~T~11A534AFC1,CE72AE4B9B,C0159BB93B,F0DBFD2D614,ECE3EB2D315
De'Luge Embroidered Tank~T~A483E5CF1,A431652E10E,95EDC8A310B,ECBFF64633
Disheveled Fitted Tank~T~14BDBA8D23C
Disheveled Ranch Logo Tank~T~840C8C5033
Dynamix Fitness Tank~T~F9243806617
Eris Basics Regular Tank~T~A11033D62BE,FA64E67EAC,B2FBD7AD478,25233BFE618,18342160619
Eris Basics Ringer Tank~T~986062EB2F6,BC0F2A4CAC,B7511F9861A,85EF3E092F7,8AEF46D161B
Eris Elite Regular Tank~T~8AFE06F61,9930A35B1A2
Eris Elite Ringer Tank~T~75579CDE61C,831A3863AC
Eris Origins Regular Tank~T~36875E0661D
Eris Origins Ringer Tank~T~7C5A29A73F
Eris Sports Tank~T~B5EEDCD733
FAILE Tank~T~1D9401F9E2
Fitted Tank~T~BE1108046C,D064ACAB60C,64DD5A9B3A,DEA658C233
Goodwin Tank~T~22795B4B6C
Grand Senora Desert Tank~T~4874A52A61F
Heat Fitted Tank~T~9EEACE3490,B8B782D5352,DD444BEEAF,ADAE6BBB33,B42C79C3B0
I Love Donks Graphic Tank~T~32372B4B3E
Island Dreams Tank~T~33BDFDD4AD,46279CAF621
Key Lento Palms Tank~T~D26C57061,04C2BBB229,E7F78324F8,580D634EAD,1A3967A71A5,C4B6175E1A4,F68D7B0C33,FBE2F3DE325
Key Lento Sunset Tank~T~4A46C7C11,40A1347629,33201974F8,BF66B203AD,9D286D8330,19A2627533
Key Lento Tourist Tank~T~96A5C18F60C
Laced Up Tank~T~2FB3A63833A
Leonida Windsurf Tank~T~0B83A3F0C1
Let's Get Loaded Tank~T~F73804C9FE
Liberty City Marathon Tank~T~11C1B7C5AD
Liberty City Wrath Tank~T~4636B7CD600
Medaillon Tank~T~F9320839622
Muscle Tank~T~088192ED1,82C4225433
Ocean Beach Graphic Tank~T~7858010FAD,1EA5D32033
Old Fitted Tank~T~814C137C623
Old VC Super Raceway Tank~T~0A42A156624,127DDE2E33
Phil's Ammu-Nation Tank~T~86911921FE,FA16812E1F,B54C769733
Racerback Tank~T~878EC1485F4
Regular Ringer Tank~T~2F42EDAA1,6A97658E2,88F2A2446C,53D7380E223,3174734533
Retro Redwood Racing Tank~T~D5E007C4F8,3BC7BC9C33
Rib Knit Tank~T~3637FDD41
Ringer Tank~T~51B0D591627,5F6E710C61F
Saute Tank~T~74FB30D63E
Scoop Neck Tank~T~567C37D8245,D0AAAD4F7,A7BEDA5C32
Scorpio Nipper .38 Tank~T~8D67A5AE33
Show Me Your Mudflaps Tank~T~8D88AF911,F03EF4FC48E,BDFD1079D2,E055D3CEAD
Simulating Person Tank~T~D1F2B1D71
Slinger Embroidered Tank~T~A363D2C633
Steel Horse Motorcycles Tank~T~41F8CAC215D
Sundown Beach Tank~T~2C7B6D38600
This/That Embroidered Tank~T~1151BF691,DF9ADBFC33,BB0E12E3B0
To Hell With Me Tank~T~448FCFFC33
Track Marks Tank~T~DD5665901
Vapid Dominator Tank~T~3B52BC2E5F4
Venus Fitness Tank~T~55A8710D33
Vice Beach Tank~T~0CF9AA50AD,2C6CEEAE62F,500535E233
Vice City Graphic Tank~T~5B0CC4291,08F027B51A5,B14D71C133
Vice City Outline Tank~T~CED4ACD3630,965CBAC8631
Vice City Stylized Tank~T~A4C9D7A21D8,94DBB8DE632
Vice City Tank~T~23A3D7A41,B1C27193109
Worn U.S.A.M. Tank~T~5707BEF0AD
Zenith Tank~T~27E5958825C
]],
        tshirts = [[
247 Big Chug T-Shirt~T~C04C0DEC1A5
247 Chuggernaut T-Shirt~T~CF26ABA133
247 Retro Emblem T-Shirt~T~2788DB8833
247 Road Sign T-Shirt~T~5F8C4952C9
247 Truck T-Shirt~T~943732A7109
2Hype Boyz T-Shirt~T~5A25A67E633
AAA Don't Make Me T-Shirt~T~3D3B3D5A33
AAA Smoke T-Shirt~T~FEE3C0AC1
Adorn Desert Race T-Shirt~T~78F47EA268,6829DD0D33
Adorn Long Sleeve Top~T~CE737F211
Ahol T-Shirt~T~166CC9421CF
Ajax Sports T-Shirt~T~9D75C1C11
Alpha Gas Graphic T-Shirt~T~A1DF87C5590
Alpha Gas Logo T-Shirt~T~C605D1214DA,BBE0BCD333
Alpha Gas Slogan T-Shirt~T~B309AA193B6
American Wrestling T-Shirt~T~7FAA11A1601
Angel and the Knight T-Shirt~T~08D0E1F633
Anguished Cornhole T-Shirt~T~5E0EFB271
Atomic Racing T-Shirt~T~BAD1B72D635
Atomik T-Shirt~T~95434B471,8788AFD2636
Barracho Graphic T-Shirt~T~617B7080C1
Basic Jersey T-Shirt~T~7291D2F9AB,795340656C,67131BE5F0,D180F357AD,AF37AC212F,C2E3561CB0
Beat 102.7 T-Shirt~T~FD6F70EC193
Bigness Long Sleeve Top~T~DC07992963B,975B8FD2466
Boxy Crew Neck T-Shirt~T~1A4CBFF01,C73699C133
Bravado Gauntlet T-Shirt~T~B4C876E161F
Bunch of Pussies T-Shirt~T~BAB6F89463C
Camnut Long Sleeve Top~T~3E985E4D27F
Cheap Crew Neck T-Shirt~T~8608964A2BC,3AED801590,A92E5C95D1,E6EA0B02601,F948AFBF63D,DEFFFB2E638,6DBB65B03B6,B8DFFBF8B0
Chepalle Slogan T-Shirt~T~EEB31F03B0
Cherry Popper T-Shirt~T~11802D37122
Circles of Hell Top~T~45347FA0131
Cleon Peterson T-Shirt~T~11873F771
CMD+CTRL Graphic T-Shirt~T~B66271FAFE,99A5B881AD,EB9FDC7433
COC No Regrets T-Shirt~T~65578D9E1,468E500C33
Complete Tools T-Shirt~T~25E56A676C
Cone Castle T-Shirt~T~8F74E08833
Confetti Crew Neck~T~A60049E71,DDC86ADD109,C87B2D07FB
Crash Out Cartel T-Shirt~T~D22F6A941,E7D495E2FB,6DD221DB17F,5F7F853633
Creased Crew Neck~T~C06D0400641
Crew Neck T-Shirt~T~6E7F7BAE1,4C3E5C806F,5353CFD1352,F1F4A7C6C1,410C2B42642,DFC0035D232,AFEC22C633
Crome Boxy T-Shirt~T~DA233D761
Crome T-Shirt~T~4E57BA3F1A3
Crystal Wave Graphic T-Shirt~T~84A12DB3AD
D*Face T-Shirt~T~B02C20C21,1F2684953E,4960D909CD
Daiquiri Republic T-Shirt~T~641E50CF613,21D8CC4568,10A729E229,21E7AD29C1,77ACF7ECF8,E7E65821AD
Day Dot T-Shirt~T~62E7307533
De'Luge Embroidered T-Shirt~T~EE9FE66F1,80D70ADB128,9AF1413B643,0F1BAA9610E,99B93ECB33
Del Perro Skateboards T-Shirt~T~C5F64C5633
Deviant Graphic Top~T~1B36978A644,CACA76AF60A,A9EFB61A33
Dig The Truth T-Shirt~T~CCF7DB8D223
Disclose This! T-Shirt~T~E1D2868A107
Dodos Rising T-Shirt~T~FA81390735
Dolls of Destruction T-Shirt~T~FF263EB5126
Drip Drops Brase T-Shirt~T~8B2CB87A9A,572E507EAD,65D86DD233
Drip Drops High Tops T-Shirt~T~74522EEB1
Drip Drops Mascot T-Shirt~T~34428AA7107,4215264C33
Drip Drops T-Shirt~T~457F50161,5834F57D35,5839F58B33
Eris Basics T-Shirt~T~AEA1FF64646,4A80B5DB647,C0E623F4AC,7D581CD1A7,E1E565F287
Eris Elite Half Zip Top~T~18811742A8
Eris Elite Long Sleeve Top~T~2A8B7F69A8
Eris Elite T-Shirt~T~5842515E1,307081A3648
Eris Origins Half Zip Top~T~E891B7601F,8A5BFAF6AD
Eris Origins Long Sleeve Top~T~F4001253A9,E244EEE53F
Eris Origins T-Shirt~T~B06082E9AD
F.C. MID Polo Shirt~T~EDFE39701,FC1455A4126,0CCDF7179B
Faded Dense T-Shirt~T~70254E665EE
Faded Flamingos T-Shirt~T~7AC80209649
FAILE T-Shirt~T~8CE4E0101A2,7EAC439FDB
Falco Ammunition T-Shirt~T~B5AE7632CC,0A4C9F6D33
Ferruccio Tucci Car T-Shirt~T~4FC3E9D364A
Ferruccio Tucci Chef T-Shirt~T~CB9DE185202
Ferruccio Tucci Luxury T-Shirt~T~F678B73A202
Ferruccio Tucci Skull T-Shirt~T~4508D45D64A
Flying Bravo Polo Shirt~T~0A6BF24B64B
Frontier Golf T-Shirt~T~02A08F781
Frontline Apparel T-Shirt~T~7E5EEAD964C
Gator Howling Moon T-Shirt~T~F40FAB041
Ghosts & Glory T-Shirt~T~5CCAC4681
Handgun Diversity T-Shirt~T~5635B19E1,8B871C40AD,A804D53B33
Hardy Wheels T-Shirt~T~DCF17B8033
Heat Basic T-Shirt~T~CD353A8690,E854953D352,026C6543AF,259A2D05AD,97B1DE9BB0
Heat Classics T-Shirt~T~0FF87E0C9B,D5D7636ECC,947F6BED60A,CF2CB286B0
Henley T-Shirt~T~F927F34A30C,0799902D1,EB6657C7352,275ACFAFAD,41E384C033,480485A1325
Henley Top~T~C99705661,D7CAA1CD3A,FB5F68F6157,ECB0CB9933,4444FAC0B0
Hinterland Logo T-Shirt~T~D7C83D796C
Hinterland T-Shirt~T~4E68A00164D
Hollow Earth T-Shirt~T~2399079E6C
Hoxxoh Long Sleeve Top~T~9CBD9BB61
Hurricane Long Sleeve Top~T~736348F264F,3E535ECB650
Hurricane Roxy T-Shirt~T~2B9563891A4,566DB91D33
I Don't Call The Cops T-Shirt~T~5C0567D4300
I Got Wood T-Shirt~T~2E6E0A66C1
Imponte Ruiner T-Shirt~T~684CDDEB6C
Infoe Long Sleeve Top~T~09B1F4811
Infoe T-Shirt~T~33AE83CD223
Island Dreams T-Shirt~T~A090EFBA45
Kenny Brewster Parrot T-Shirt~T~1685F1101
Key Lento Palms T-Shirt~T~C51AADE518C
Key Lento Sirens T-Shirt~T~F49307C3653
Key Lento Sunset T-Shirt~T~F260240F1,B6262A6468,EA0310B8166,D2B3E37FAD,A7D98DCB41,29CA12E233
Killtelligence Provisions Top~T~CE6F92142E3
Killtelligence T-Shirt~T~AE0806641F
Leonida Anglers T-Shirt~T~0F4A27473E,899D52A8AD
Leonida Cocktail T-Shirt~T~F6418C28613,0E0B3BD31,050829B568,00233EB5F8,1C2657F1AD,2873F08C41
Leonida Cocktail Top~T~7829596AB0
Leonida College Polo Shirt~T~DFC59CFF654
Leonida Flamingos T-Shirt~T~DBCF0487613,C7DD5CB86C,EA18A12EAD,EAC9A27C41,C9805FEA30,D686FA0B33
Leonida Flamingos Top~T~E556B28B109
Leonida Marine Center T-Shirt~T~B244E386655
Leonida Mermaid Top~T~65DB34CEDB
Leonida Oranges T-Shirt~T~2ECBE6BE28D,DE6746EE644,8BF724A7142
Leonida Sunset Palm T-Shirt~T~5840BCFB656
Liberty City Slogan T-Shirt~T~8B6E84F8657
Liberty City Swingers T-Shirt~T~46D5185133
Liberty City Wrath T-Shirt~T~ABC18B9C33
Liquid Wilson T-Shirt~T~73AA7BA533
Long Sleeve Crew Neck~T~F8511DD01,FB30238E33
Long Sleeve T-Shirt~T~3554529D1,79FED63933
Los Santos Pounders T-Shirt~T~7372FDCE1
Los Santos Saints T-Shirt~T~5E662DA044
Lost Alien Top~T~F717560C29
Lure & Reel Graphic Top~T~7641DBFB65E
Maibatsu Sanchez T-Shirt~T~0A6DD67822F
Map of Leonida T-Shirt~T~9F01C6991,4B7E9F9029,54F5B27E109,9F6FBF97AD,9146AB1F41,AE6E657233
Map of Leonida Top~T~909909291,A3E4AFC029,5446F75F65F,FE5CE4AFAD,47F6F7E241,B40CD01030
MID Baseball Shirt~T~54EB05C0240,137F6F9A662,85CDE785663
MID High Roller T-Shirt~T~0809993A1,63D5D0D532,1A403DA733
MID Mascot T-Shirt~T~5AE853581CE,6D2EF7E528D,8A74326F664
MID Strike Twice T-Shirt~T~759F74681,AF6467F129,41258B75167
Mr Enigma x Peewees T-Shirt~T~0AF746CD122
Nauti-Gal / Dirty Buoy T-Shirt~T~85AFAB06613,D0A5C4F31,742706D168,A99A72DBF8,E0E66172AD,BFF49F8F41,D31CC5DF33
No. 26 T-Shirt~T~B0A1EDFC668,9E454943669
Ocean Beach Graphic T-Shirt~T~2DF1FF921,E035641A33
Ocean Beach Graphic Top~T~77825820AB
Orson Keele Polo Shirt~T~FBC6550066A
Overthot Bricks T-Shirt~T~0F9D621F109
Peace T-Shirt~T~17334D036C
Pegsty's BMX T-Shirt~T~D4D7EA19611
Phil's Ammu-Nation T-Shirt~T~0574CEEE1
Pisstol Pack'n Graphic T-Shirt~T~37B17A361
Pisswasser T-Shirt~T~AE615FE963C
Polo Sweatshirt~T~DFFB9D731,98560E29107,A714ABA633
Principe Alvino V1 T-Shirt~T~F879328F1
Quarters T-Shirt~T~2BE2A9392B4
Queen Andrea T-Shirt~T~7F6E9B4C223
Quickscope T-Shirt~T~70A2EC18F0,5344B15C9B,7E208713157
Rampageous Graphic T-Shirt~T~D673EE711
Ranch Rodeo Style T-Shirt~T~AC5855F5649
Reach For The Skies T-Shirt~T~6C548872FE
Real Dimez Photoshoot T-Shirt~T~D8F9BC131
Real Dimez Rap Top~T~0A007D161
Real Dimez Script T-Shirt~T~27B2D9841
Reel T-Shirt~T~46A7D9521A4
REEL1 Long Sleeve Top~T~258B784E670,8EA89215671,2D6CF66E33
Retro BJ Smith T-Shirt~T~8AE423215F4
Retro Clarion Racing T-Shirt~T~D8DD95A6AD
Rib Knit Polo Shirt~T~02C11CE81,F7D387112,65DFE328673,124BBC0168,0CF83156193,F5ED0224166,A1CAD9E1FB,B3187C7C30,9F2B55C233,5B76CE56674
Righteous Slaughter T-Shirt~T~685B655E675
Ron English T-Shirt~T~20A0DECA13F
Rusty Anchor T-Shirt~T~B50E0DC43D,C459682E33
Santo Capra Sports T-Shirt~T~F81CF70EBE
Saute Long Sleeve Top~T~882C7294CD
Scorpio Nipper .38 T-Shirt~T~A3F3D2BD1
She's My Swolemate T-Shirt~T~9E1C09EA1
Shitzu Hakuchou Top~T~DF5CA0F315D
Shodi T-Shirt~T~83639DF0AD,1F624B7E67A
Shunt T-Shirt~T~8043CA7633
Slim Crew Neck T-Shirt~T~8FC0EC780,1DA989131,72F930496C,2D74AB41AD,B190300A67B,A2E792B967C,9E508CF367D,0F0D6B0367E
Slinger Graphic T-Shirt~T~3A24D03B9B,9DC5E49B33
Slinger Logo T-Shirt~T~F820770B33
SOB T-Shirt~T~FE0D83D71
Stacha 19 T-Shirt~T~557FB7B9BE,42A8120A87
Stacha Long Sleeve Top~T~81A1656E680,B895D246681
Stain-Effect Vintage T-Shirt~T~321AA4AD257
Stained HVY T-Shirt~T~9AEBA3F2AD
Stained T-Shirt~T~3317F41BAD,AE5BCAD2682,A60159EC9B,CA93833D683,25D5D99727B,F849DEA9684
Surfing Manatee T-Shirt~T~6042DF3529
THIS/THAT Long Sleeve T-Shirt~T~DCA0F6541,E8338D79FB,CADB52C9CB,467C46A133
Thrillbilly Life T-Shirt~T~C0EAC5B3D2,7F18C348AD
Thrillbilly Mud Club T-Shirt~T~916767E51,62AE0A73D2
Tuff BMX T-Shirt~T~EB8B177F15D
U.S.A.M. Combat School T-Shirt~T~608A5F9861F
U.S.A.M. Graphic T-Shirt~T~475AFCCE687
U.S.A.M. Just The Tip T-Shirt~T~49D5322EDE
U.S.A.M. No Snakes T-Shirt~T~861B3DD161F
US Army T-Shirt~T~E57B4E08687
Vapid Dominator T-Shirt~T~5AF1F65F61F
Venus Fitness T-Shirt~T~9AA9BC291
Vice Beach T-Shirt~T~89073F97C1,1CC379EF62F
Vice Beach Top~T~B16D4BF5B0
Vice City FM T-Shirt~T~2EE206EE33
Vice City Graphic T-Shirt~T~473DEC58688,AFB23555689
Vice City Graphic Top~T~986198A21,665C35D433
Vice City Leonida T-Shirt~T~285679DB1,F5CA14C333
Vice City Narcos T-Shirt~T~5254D23360C
Vice City Ocean Beach T-Shirt~T~E7D313AB33
Vice City Outline T-Shirt~T~8239476168A,E5EBEF7F33
Vice City Stylized T-Shirt~T~76D79B3868B
Vice City Stylized Top~T~09D97B901
Vice City T-Shirt~T~FBB41B171,0CDBDA202A,0A6CB88868B,AF5C8269CD
Vice City Top~T~53B590872A,8A3CFD91B0
Vice Vinyl T-Shirt~T~9C9062491
Vintage eCola T-Shirt~T~76017954D9
Vintage Evacuator T-Shirt~T~1EA20D9C1
Vintage MeTV T-Shirt~T~9177303F61F
Vintage V-Rock T-Shirt~T~7D1487826C
Washington Beach T-Shirt~T~E3625100691,83A994A45F1
Watson Bay Crawfish T-Shirt~T~3E27A9D9EF
Weathered Ringer T-Shirt~T~99170D201,6684AF71C1,AC9D3DC1692
Western Motorcycles T-Shirt~T~C5214BCCC0
Winged Lightning T-Shirt~T~024FA33C33
Zenith Sports T-Shirt~T~432F8D363F
Unnamed A14F843D~T~A14F843D0
Unnamed A247D872~T~A247D8720
]],
        watches = [[
B&G Ark Royal Ashore~W~DDAA75D6697,617AEA39698,484BB7DB692,DE00E343699
B&G Ark Royal Quantum~W~9287928C69E,A7C2BD0269F
Chunky Wood Bead Bracelet~W~0AAD7FFB6F,D6EE987E71,DE36A70E35
Classic Analog Watch~W~55C9D86035F,C24FBEB7360
Crowex Ambassador~W~D683C5286A9
Crowex Ambassador 'Sprunk'~W~C4B121836AB
Crowex Octane 'Bobby Ambrose'~W~3CA00518381
Crowex Octane 'Kaleidoscope'~W~A01E4C136AC
Crowex Octane 'Orca'~W~4FE62BA46AD
Crowex Submerge 'Ratface'~W~96BCBC6A6AD
Multi Bracelet Set~W~24B8A21357E,5054794A580,36F946946AF
Novak Laurent Argonaut~W~4314CA460,6F88A32D6B1,C1BEC798698
Novak Laurent Haute Grandeur~W~E04D3AA76B2,2DABD5636B3,3C90732C6B4
Takio Digital Sports Watch~W~8459F6C847,9232927D6B6
Takio Digital Watch~W~CBC90BF81,FD0BEE7DBE,AA79495517D,9987A77268,55701E08625,47AF03C29A,0E9A11951A3,BD0D6D4185,5D752F4E6B7
Triple Chronograph Watch~W~E3F8C1FE6BA,D12F9C6C6BB,E7847A6B6BC,79EEEBD36BD,3ECF2F6C6BE,BD36EECF6BF
]],
    },
    {
        armor = [[
Body Armor~A~AA9DECEF1,4F08B5C23,5C5350575,39FC8BAA7
Motocross Chest Guard~A~6EF3077FA
]],
        bags = [[
Parachute Bag~P~916416E4B,4E50A4A8C
]],
        bands = [[
Rear Tied Headscarf~H~CC4BF06011,BA12CBEE12,258122D113
Silk Headscarf~H~80C7595814,9305FDD515,37C2C75416
Tied Headband~H~FBF90A0117
VC Narcos Headband~H~E5F3BFCF18
]],
        beanies = [[
Rib Knit Beanie~H~6091BFD31,73FD66AA1E,6E425B341F
]],
        bodysuits = [[
Basic Swimsuit~Y~F4BC19FC25,0EE34FAA26,29AF054127,3EF32E7D1,6487D1ED28,C91A42B529,3F79AF762A,9ED1CC662B,67F501CC2C,DAE4E64A2D,59DD65A92E,0FDBD03B2F,490CC29C30,4B1C482731,2D840B8B32,93F7579033
Bigness Bodysuit~Y~BB8BC8AE34,20AC92EA35
Cross Strap Plunge Swimsuit~Y~E8C0F3AF36,0E99BF6037,1FEAE20238,41D225C815
Double Cutout Bodysuit~Y~1E88660439,CA1E3D2D3A,AD4803813B,D8E3DAB83C
Eris Basics Bodysuit~Y~1077E1993D,222284EE1,018D43C43E,F3C2282E39,387431913F,4A44D53233
Eris Elite Bodysuit~Y~7473A9BF1,661C0D1040
Heat Swimsuit~Y~16F57F7C41,04F7DB8142,DF190FC443
Island Dreams Swimsuit~Y~2D1F8AD644,106E517445
Lightning Strike Bodysuit~Y~CD456C2146,3273367747
Mesh Plunge Bodysuit~Y~18D0D2F248,E4B4EABB49,096334174A
Net Sleeveless~Y~6ACD0B771
Ripley Basic Swimsuit~Y~1B79E8D74B
Santo Capra Swimsuit~Y~3BD7493F4C
Side & Plunge Cutout Swimsuit~Y~07C25F9D4D,ACEE29F636,E33696864E,F577BB084F,BD1CCA5350,D104F22315,0366D6EA51
]],
        boots = [[
Ankle Cushion Logger Boots~F~AF3B792A52,F3A281F35A,08E0AC6F55,9C5853645B,4DAA36015C,7FF59A9F58
Ankle Work Boots~F~D59D86AE1,E54125F552,08BBECEA3,62F49FD35D
Block Heel Ankle Boots~F~960DEC7C5E,2D1E84D45F,4D4B09DF60
Combat Boots~F~572496A31
Knee High Leather Boots~F~644087CE65,F3D6736B66,80418C4367,C9441E4368,8E8728CE69,2FF2680E6A
Knee High Pony Hair Boots~F~2B2A5E7A3C
Leather Platform Boots~F~1080942B1,4B4336F36B,35035D3068,5727A1786C,4341F9AD3A,1EB630966D
Lightweight Hiking Boots~F~07ADE72B72
Lightweight Tactical Boots~F~F4F941C21,99700AAD7,E3231E1673
Motocross Boots~F~B777AC7CA
Side Zip Ankle Boots~F~161FE7D15F,B20E9FB05A,DBB8F3047B,5EEFF9747C
SN Knee High Boots~F~1EC345B05F,D789BACE5A
Stitch Detail Cowboy Boots~F~063CB46B7D,BC56A0A07E
]],
        bracelets = [[
Braided Leather Bracelet~K~02693B8361,F3E79E8082,4FD9D66784
Chunky Cuff Bangle~K~8190EFB97F,4AEA826D85
Cowrie Shell Bracelet~K~8968A66286,B327F9E033,57A9C2E587
Dainty Charm Bracelet Set~K~3EC38D8F7F,B0E8235588
Double Chain Identity Bracelet~K~2D366A6F7F,A9B4638585
Double Chunky Bangle Set~K~75C4820489,ECAC6FCE8A
Heavy Cuban Link Bracelet~K~787653C38B,8A3BF74E7F,C30268DA85
Heavy Skull Link Bracelet~K~E0B8F1198C,D38656B47F,52A4D4EB85
Interlocking Chain Bracelet~K~6539DB497F
Silicone Wristband~K~375396038D,519ACA918E,AC4D7FF58F
Woven Cord Bracelet~K~C1F6C9EC90,96D073A072
]],
        bras = [[
Balcony Bikini Top~B~69E4C5B191,A4543A8F92,3F9BF11C93,5B16A81594
Balcony Bra~B~9F022EE995,2B67C7B296,8DA08C2697,705F51A498
Bandeau Strap Bikini Top~B~94E6818099,070CE5D79A,F766468A9B
Cross Strap Bikini Top~B~3385E9154D,25B04D6A4E,A60BCE239C,D8D033AB9D,0133847135
Denim Racerback Bra Top~B~FBC14C6E9E
Double Back Strap Bikini Top~B~D3233CF54D,E461DF724F,508537BB9F,182546FCA0,77D5865BA1,A9ABEA0BA2
Eris Basics Cross Strap Bra~B~B762E0223D,A9A944AF1,CE588E1139,72E4D70BA3
Eris Basics Cutout Bra~B~E0101FC03D,CEB57D0339
Eris Basics Cutout Top~B~37B064763D,25BAC08B39
Eris Basics Long Sleeve Top~B~F59AA08C3D
Eris Basics Racerback Top~B~3A388C3BA4
Eris Basics Sports Bra~B~01E2019EA5,FD5C7893A6,CBA51525A7
Eris Basics Thin Strap Bra~B~C83CACB11
Eris Elite Cross Strap Bra~B~17451FE9A8,81227386A9,008EF27DAA
Eris Elite Cutout Bra~B~46F7ED82AB,54BA8907AA
Eris Elite Cutout Top~B~1BF9AD09A8
Eris Elite Long Sleeve Top~B~54BF5F2CA8
Eris Elite Sports Bra~B~4D6818A9AB,5B59348BAA
Eris Origins Cross Strap Bra~B~299AC4943F,24D9BB1233
Eris Origins Cutout Bra~B~ED56BA4DAC,023EE41DAD,1074808833
Eris Origins Cutout Top~B~0A3F09943F
Eris Origins Long Sleeve Top~B~03473C393F
Eris Origins Sports Bra~B~37326C3EAC,28F3CFC1AD,F08FDEFA87
Flying Bravo Tube Top~B~77C74A6A9B
Halterneck Cotton Sports Bra~B~A23140D9AE,88458D0241,968B298D42
Heat Halterneck Sports Bra~B~B84E6D13AF
Heat Racerback Top~B~52BAD828AD,F8EAE5FA43,BDA42A9FB0
Hoop Bandeau~B~E7055EB51,F03F71294F,D3B3B81215
Paneled Bustier~B~6D3B06ACB1,02DAD88BB2,5A98B754B3
Peachy Chics Tube Top~B~8A84EFE5B4
Ribbon Tie Bikini Top~B~AE9353E9B5,76D331DC1,2DB3D228B6,2F87AADA4D,31D5A7E2B7,4E62E0FC37,E3C03E42B8,C8E155F79D,AE6120F715,14F32207B9,84054C40BA
Ring-Linked Bikini~B~F0B04300BB,E5732C86BC,032EE7FDBD
Santo Capra Sports Bra~B~85C10CD2BE
SN Ring-Linked Bikini~B~2C653A69BF
Square Micro Bikini Top~B~4FD5CABD9D
Square Scoop Sports Bra~B~7C21D1941,C2515ADAA8,6D29B088C0,154503DCC1,6DE93523C2
Stacha Bikini Top~B~F2A9DC15C3,E81D4700C4,F91368ECC5
Strapless Tube Top~B~810CDDFD1,96CE0863C6,2624A70EC7,12C0004533
Stretch Bandeau~B~3B0D2A0EAE,555F5EB2C8,28D005941,0C774CDFC9,244DFC90CA,9F9DF32ECB,83113A15CC,1E997123CD
Thin Stretch Bandeau~B~B6420735CE,5D27D506CF,6B697189D0,F0E27C7533
Thrillbilly Life Bikini Top~B~9319EA69D1
Thrillbilly Mud Club Bikini Top~B~65540EDED2
Underwire Clasped Bikini Top~B~36F8C249D3,E784A35E37,B5623F1AD4,4DCEEFF59C,28CD25E2D5,209E9595D6
]],
        caps = [[
'L' Baseball Cap~H~6E2A9DB7D8
Alien Pussycat Cap~H~8DF85FA6D9
Always Late Cap~H~E74F693EDA,D8F1CC83DC,CD8F35BEAD
Ambrosia Cap~H~5DC922D9DD
ARM Visor~H~EB02335AC8
Army Cap~H~E1CD9FB31,A68829211E,7B22D2577
Bargain Cap~H~E02E58B76C,75DD8417D9
Baseball Cap~H~10763B8BDF,6A9FF361E0,5CD557CCE1,14B437AB44,01E19206E2,1E7E4B3FE3
Beach Visor~H~73C480D1E8,E707E756E9
Boone Speedway Cap~H~1AD69CF5EB
Cellerica Cap~H~8D2FBCF533
CMD+CTRL Cap~H~C1E09205EF,E9BE61C0F0
Cone Castle Cap~H~8A5FFF5AF1
Crosstown Cap~H~5A6668801,64ECFE9DF3,30A9150635
Curved Brim Visor~H~A76826D5F4,94A98158F5,B83F4883F6
Daiquiri Republic Cap~H~93FDE1DEF8
Delights Cap~H~771890C7F9,F9C51622FA
Dino Golf Cap~H~126ABF6CFB
Dodos Rising Cap~H~36BD56FE1
Don't PMO Cap~H~1E0A56B3AC,2C28F2F0FC,608ADBABF1
Donnie's Cap~H~2CDFA0D6D9
Drip Drops Cap~H~D764627A90,2532FE16FD,C922C5F735
Earn Stripes Cap~H~2F07EC52FE
Eris Elite Cap~H~793090821
Eris Origins Cap~H~838C21B1101,5394C86F102,9E4FDDE4103,8810B16687
Flying Bravo Cap~H~F957CB5F106,8664857EC1,14987D5C107,1E13DCF0108
Gellhorn Raceway Cap~H~DC742269F1
Heat Baseball Cap~H~F59ABBC4A8,3333220210A,74707C08C2
Hollow Earth Cap~H~0CE0DD796C
Hunting Cap~H~614EAD3C10C
I Got Piped Cap~H~B25602D410D
Island Dreams Cap~H~FC983A9444,529EE8F410E
Keep It A Buck! Cap~H~FFD7411210F
Key Lento Palms Cap~H~E04CB201110
Key Lento Sunset Cap~H~BF56975E111
King Gator Cap~H~A52CB3DB112
LC Cycles Cap~H~4684C1CD1
LC Penetrators Visor~H~24C0A1A0113
LC Swingers Visor~H~CA04EC0E107
LC Wrath Cap~H~DA9224C2114
Leonida College Cap~H~1E8B042D115
Leonida Mermaid Cap~H~E1501DEF19
Lines and Hookers Cap~H~4E064531117,B236265B118
LS Corkers Visor~H~365B44D5108
LS Panic Cap~H~5C65A2A611B
LS Pounders Visor~H~DA7F0D1EAC
MID Modern Cap~H~E7CF39D51,938996B368,31263FBEC1
MID Vintage Cap~H~5774CC7B1,1C7908E8C1,FCD1FABB15
Millport Cap~H~D3F68F2E121
Mr Enigma x Peewees Cap~H~BAC05CC2122
Mud Club Cap~H~6413CE09123
OK Jeans Cap~H~DA913A1F124
Old Army Cap~H~5FAD1B6C7,8D5B76C8125
Onguard Cap~H~5F659452A8,4AA9125D126,1A383F842F
Phil's Ammu-Nation Cap~H~6387E8591,79DD14FF128
Pollo Diablo Cap~H~3B8A609812A
Probe This Cap~H~B6F5576C1
Quickscope Cap~H~D42A3698FE,DF9C4D7CAA
Ranch Cap~H~768309D312C
Rattlers Tavern Cap~H~D8A59BE4AC
Redwood Racing Cap~H~A865ED9820,954638CD33
Ripley Cap~H~8705AC2C12F
Rod's Racing Cap~H~C62B1D1B130,72D70CBF131
Sahara Mirage Cap~H~7E9267C312B
Scorpio Cap~H~6B06E44F3E
Shodi Script Cap~H~18B37505108
Slinger Cap~H~40B78E1F9E,2CEE3038134,CA8C176A33
Stanley Engines Cap~H~D20B0D97135
Stronghold Cap~H~15746C4CD2
Taco Bomb Cap~H~02329F04137
US Flag Cap~H~37327447139,0894970C13A
VC Flamingos Cap~H~A65912A513B
VC Graphic Cap~H~9BBAFB2B1,76022FBA41
VC Manatees Visor~H~4B3E6E9BC9
VC Narcos Cap~H~1D5CFEE113C,AE51C12A13D,13FD4A9213E
VC Real Estate Cap~H~9251EBB913F
VC Stylized Cap~H~AA84BFA3140,A9D61761141,4B8881B0142,0B33DAF3143
Vice Beach Cap~H~285D94721,371B31ED144,9E58813EB4,B05A2541140,76D7584D145,CFAD63E7146,B813B3DC147,0887FA90148,4B2CDD70149,1CCE7E2814A,F965B75714B
Vice City Leonida Cap~H~AC5BBFF914C
Vice Vinyl Cap~H~897634351
Video Forever Cap~H~7425D2E6F1
Watson Bay Cap~H~4250EBE914D
]],
        cargos = [[
Baggy Cargos~L~E088AD641,7C2FE4B0DA,B32752A214E,C87C7D4C14F
Cuffed Utility Cargos~L~5D8591E71,918AF9F1150,24DDA094151,16480369152
High Waisted Zip Cargos~L~1E015DBA153,9D8DDCD1154,56CECF54155,C19824E1156,D2E1C774C1,448A2ACB32,3A5F1675157,8B373824158
Hunting Cargos~L~9D37F3EF10C
Large Pocket Cargos~L~386026F6F0,2C620EFA15D
Lightweight Cargos~L~F53B25871,E75209B515E
Loose Fit Utility Cargos~L~29F12AA715F,3AFFCCC47,17BB063B160
Pre-Loved Baggy Cargos~L~3B3F74BE161,48ED1019162,F1E9621314F,CB09945443,D565A90CEA
Pre-Loved Utility Cargos~L~38400A786C,46E927CA163,AA7B6EED164
Tactical Cargos~L~5071BD4A14F
Utility Cargos~L~3C751572170,6CC7F38B7,9BBD5171163,7ECC178F152,8DFEB5F415,5463C2BF9B
]],
        chains = [[
Bead Choker~N~2C072DCD171,19508860172
Beaded Choker~N~44721EF4173,522CBA69174,87C1259181
Bejeweled Body Chains~N~33B535E47F,83E2D60A88,2167914985
Boxing Glove Pendant~N~C3A087DC7F
Cowrie Shell Necklace~N~EDC7B304178,1553821F179,8C116F9917A,DC8A108917B,525BFC2F33,79CECB1417C
Double Chain Necklace~N~058D22F67F,50D7B98A85
Fishbone Choker~N~7C29D1B67F,1FBC98DD88,25DEA52185
Large Opal Pendant~N~BB637E1217D
Paperclip Chain Necklace~N~0767B6797F,275CF66388,159A52DE85
Small Double Pendant~N~94BC036D17D
Small Pendant Choker~N~366752BC17D
]],
        coveralls = [[
Bath Towel~X~AFFEB86233
BDC Hazmat Suit~Z~DB6FFE03D8
Eris Basics Unitard~Z~8D5DE8563D,60740E831,6AB9230D39,B86A3E723F,A6779A8D33
Eris Elite Unitard~Z~EC27A5EC1
Peewees x Mr Enigma Onesie~X~AD37E894D7
Scared Shit Coveralls~Z~5EB877B835
Sleeveless Turtleneck Bodysuit~Z~EC90AA991,FF3BCC0835,DB67084633
]],
        dresses = [[
Adorn Mini Dress~Z~D3A6F89B68,B13B33C4126,C68C5E6617E
Backless Halterneck Mini Dress~Z~2C868A97CE,3E552E3415,4E0BCDA117F,219574E1180,6970846A181
Cutout Strappy Maxi Dress~Z~07E3474A1,E39CFEBA2A,F68DA49F109,64187FB3C0
Ferruccio Tucci Mini Dress~Z~60BDCF9F182
Front Cutouts Mini Dress~Z~A548C7C295,DFFBBCC7183,8DA49816184,88C40EB9185
Heat Zipped Sleeveless Romper~Z~7DDFA321AE,8FA946B43A,13774E5E33
Knit Mini Dress~Z~6F5D2EE9186,E832A1B250,7E11CC52D5,E54F9BEC187
Leather Strapless Fitted Jumpsuit~Z~E6AEEE841
Map of Leonida T-Shirt Dress~Z~D95363431,83B2B803109,A15E8AE4AD,A2866C5241
Martini Glass Mini Dress~Z~86AFEC11188
Peep Hole Halter Mini Dress~Z~E9FC572668,1BC2BAB2DC,0C6E1C0912,C5240D7633
Satin Slip Dress~Z~633C252A189,916E7DE618A,7157C161CC
Scoop Neck Side Slit Dress~Z~0E7588131,2BCCC7B518B,6315315170,E9903E4118C,6B0EC144DC,3D7FEB1B18D,1E63A7EF18E,140B933B18F,3747DEAF190,464577AE191
Sessanta Nove Romper~Z~06AC526E192
Side Stripe Mini Dress~Z~7C834A491B,7E4C4DE7193,8C32E9B4AD
Single Slit Mini Dress~Z~C67386F1194,CA9C200B195,5D6A4F8C196,F8A5EB55197,D312202E198,FDCE7AD1199
Sleeveless Mini Dress~Z~A1E5951919A
Spaghetti Strap Mini Dress~Z~D00CFECA19B
Strapless Fitted Jumpsuit~Z~7ABA16D019C,1B63D7ED19D,0900332619E
Strapless Mini Dress~Z~2E686ADD19C,6DF76A1252,2021CE5019F
Strappy Bodycon Dress~Z~61DC3FEA19C,C6C8095C52,F69073441A0,D8A1AD0F1A1
Thin Cross Strap Romper~Z~34EC2FF71A2,4226CA6C2A,FB963D4C3E,5046E6AC126,7B81BD211A3,884857061A4,89CA59B2C2
Twin Shells T-Shirt Dress~Z~76A1F4B11,BCD3AA4429,CF2A4EF1AD,EB9B07D61A5
Zipped Sleeveless Romper~Z~3C1B1F991
Zkee Cutouts Mini Dress~Z~B67DEA2C1A6
Unnamed 88D65FCA~Z~88D65FCA0
]],
        earrings = [[
Drop Earrings~D1B2AE76C~2B3932691A7,1016725B1A8
Earlobe Giant Hoop Set~DCC2298F7~8FD3FCC71A9
Earlobe Hoop Set & Studs~DCC2298F7~0DCFC4901AA
Earlobe Huggie Hoop Set~DCC2298F7~5FFFB2A23B
Earlobe Thick Hoop Set~DCC2298F7~C9723BD61AC
Earlobe Thick Hoops~DCC2298F7~5A71FA8B3B
Earlobe Twist Hoop Set~DCC2298F7~D83C8DE73B
Earlobe Twist Hoops & Studs~DCC2298F7~493604D51AC
Geometric Drop Earrings~D1B2AE76C~1D5192CC1AD
Interlinked Hoop Earrings~D1B2AE76C~855365A07F,206EA7CB85
Large Hoop Earrings~D1B2AE76C~4F4A12467F,70C2D51388,6692140D85
Left Beauty Mark Stud~D0F327CC6~C92FF40485
Left Brow Bar~DC003799B~1A21281085,F710E2231AE
Left Brow Hoop~DC003799B~1F6E891F85
Left Helix & Conch Set~D3F69BB8E~51B40FB61AC
Left Mid-Helix Hoops~D3F69BB8E~3F9008031AC,CB615D5F175
Left Upper Lobe Studs~D3F69BB8E~695465D51AC,EB6789E51AA
Medusa Stud~D0F327CC6~81A6318085
Nose & Septum Rings~DDF1E409B~B31EF9E185
Nose Ring~DDF1E409B~514D4B1A7F,D3AEFC5E1AC,01C26B7985
Nose Ring & Stud~DDF1E409B~F7EB8CB61AC,76B9075C85
Nose Stud~DDF1E409B~2BED3F5A85
Right Beauty Mark Stud~D0F327CC6~1A6C485685
Right Brow Bar~D5C2426FA~1CFB234285,906A31091AE
Right Brow Hoop~D5C2426FA~DBF362AB85
Right Flat Star Stud~D93D0787E~D9A991571AC
Right Helix & Flat Set~D93D0787E~2FED94F61AC
Right Helix & Tragus Set~D93D0787E~8875E24C1AC
Right Mid-Helix Hoop~D93D0787E~F10F3F437F
Right Rook Bar~D93D0787E~C0572A5D85
Right Tragus Stud~D93D0787E~86C2D59B85
Septum Ring & Studs~DDF1E409B~0E31CC9F1AA
Simple Open Hoop Earrings~D1B2AE76C~6851E2797F,199D550985
Thin Hoop Earrings~D1B2AE76C~02D135CB7F,CD71CB0D85
]],
        faces = [[
Bigness Mask~M~C781EA511AF,6D1A35831B0
Creepy Woman Mask~M~7B4AB8F21B2,295FD6EA1B1
Diving Mask~M~F7016E221B3
Full Respirator~M~E2473AE81
Half Respirator~M~78B5145F1,8C5F3BB31B4
Hockey Mask~M~99AAD10D1B6,3BFC95AE1B7,69BB712B1B9
Old Person Mask~M~7DA2183B1BB
Surgical Mask~M~4746AC23F8
]],
        gloves = [[
Mayhem Racing Gloves~U~51A1206F1BD
]],
        goggles = [[
Hunting Shades~G~2EB372921BF
Shooting Glasses~G~434E35A01C1,26F77CEF12B,342B975B1C2,5090D0251BE
Sports Wrap Shades~G~CC9076991,453A0C4612B,17F05D1890,E7EB5B5C1C3,38A7886129,06B222E81C4,E5FDA97B1C5,587D467D84
Thick Wrap Shades~G~AF02F5831C8,6AAC16F51C9,CF60F0411CA,4B0767481CB,429C2EAD149,CEEDEE031CC,0609C70B1CD
Visor Wrap Shades~G~ECF5262F1D1,1684794D1D2,BB3342AC1CC
Wide Visor Shades~G~EAA4E0A61D5
Wrap Shades~G~64EBDF02AA,133EBBA91D7
Wraparound Shades~G~E460C7DD1CE,A90DD1381D8,B9AE72793,9B19354F1D9,F21B63521DA,D83CAF951DB,0E8A9C3047,1D5039BB1DC
]],
        grills = [[
Full Grill Set~J~E267091F1DD,2D949F891DE,14A3ED981DF,F33AAAC61E0
Partial Grill Set~J~492B56B61E1
]],
        hats = [[
Aimtru Boonie Hat~H~09E213DE1
Akedo Bucket Hat~H~49E1B68A1E2
Bucket Hat~H~2C1CFB011E4,557A4DBB1E5,19F1D6AB1E6,B85F97101E7,0913B88F1E8,5F83656D1E9,346B0F3D1EA,830D28E01EB,3DF622531EC
Clive's Bucket Hat~H~37AF12251F3
Cowboy Hat~H~66A91A561F4
Fur Bucket Hat~H~1B90C4AB1,2BC065067B,06CE9B271F5
Genuine Cowboy Hat~H~310C2F1954
Lezard Bucket Hat~H~CC433BBF1F6
Lips Bucket Hat~H~26C6F3E587
Raffia Panama Hat~H~AA4A7F671F7,6AEA00A71F8,3AFC6F731F9,9883DBDA1FA,180A5AF11FB
Real Dimez Bucket Hat~H~3A52A2C81FC
Stacha Bucket Hat~H~00DA247C1FD,4DAFC1C61FE,0B733D3E1FF
Three Sheets Hat~H~99CFD6D9C8
VC Stylized Bucket Hat~H~A2A96BB8D8
Wide Brim Sun Hat~H~0A927230200,BD5CD82E201
]],
        heels = [[
Ankle Strap Stilettos~F~ABDDBA20202,FA01D66F52,92D3D2BD203,6FFAF0AE66,B06A433967,40BF0C357F,2837B2DA15,E4E0AC2D204,57091078205,240FDC5A206,C2AEE7C2207,0B8DF001208,D23FB8BBCD,D37F096A209,DC3F3DC220A
Ballet Flats~F~67529CC320B,1770EE5D20C,EAC2150020D,04BA48F020E
Peep Toe Stilettos~F~F98D132F20F,31B30392210,E742EE9B211,1BF9D808212
Twisted Strap Stilettos~F~536C21F765,95B4268A66,2BEAB3213B,4526856C85
]],
        helmets = [[
Bicycle Helmet~H~14CFC80D213,385F0F2B214,0B8EB58B87
Final Chapter Biker Helmet~H~C3A45326215
Flight Helmet~H~76406B42216,6503C8C9217,8B1194E4218
Motorcycle Half Helmet~H~CA016058219,A1730F3C21A,BCD8C60721B
Off-Road Motorcycle Helmet~H~588C7D0121E,46F4D9D221C,E24D908587
Open Face Motorcycle Helmet~H~EEB60A7A21F,1D08671E220,80BC2E88122
Skate Helmet~H~A2CEE74C1,CC2F3A0C15,855DAC36218
Sport Motorcycle Helmet~H~70B706D93E,431EBB2221A,9E66F1B5222,9130574833
]],
        hoodies = [[
Baddie Cropped Hoodie~T~7ED8F429AD
Baddie Zipped Hoodie~T~F183CFBF193,CD1606E4135,0DED089139,1FAAAC0CAD,98A3197BB3,FB25E3039B
Basic Zipped Hoodie~T~1BE2FD881F,AAD9108DF8,019AA11B6D,F0397E59226
Drip Drops Lips Hoodie~T~9DDD595F1,8B8334AB9A,B005FDB0AD
Eris Basics Hoodie~T~43D0BDEFA7,C3B33DB222A
Eris Elite Hoodie~T~17DBE60222B
Heat Zipped Hoodie~T~0E228790AE,BCF8E226A8,2861BC0EAB,31B04EABAD,AAB7BDA42F,3BE6631743,6D55C601107
Hurricane Cropped Zip Hoodie~T~787BDC3D22C,833DF1C12A,5500154622D
Key Lento Sunset Hoodie~T~B446863968,E277629A109,E153BE25F8,2F617C6DAD,0A75B29630,DC3AD621B0
Orson Keele Pullover Hoodie~T~7C74AF3633
Overthot Pullover Hoodie~T~2165E1561,371C0CC2F8,6C5AF73FAD
Santo Capra Pullover Hoodie~T~00EB36E5BE
Shodi Pullover Hoodie~T~6A6C0B25234
Vice Vinyl Zipped Hoodie~T~E6E13A7A1
Vintage Ripley Hoodie~T~565E666DAD
Vintage Ripley Logo Hoodie~T~011EBBEF235
ZIP Pullover Hoodie~T~31A8199E236
]],
        jackets = [[
Andy's Biker Jacket~O~315C9C28239
Anna Rex Frayed Jacket~O~BD120A3223A
Baddie Cropped Denim Jacket~O~397A030423B,26ACDD6623A
Baggy Trucker Jacket~O~555DEFA01E9,6A11990715
Bahama Mamas Denim Jacket~O~42FE94E823A
Bigness Zipped Track Jacket~O~59700496AC,83AF591423F,9F35101F240
Classic Biker Jacket~O~8F23675E1,9C3F71EC239,0263CEF9243
Cloax Racer Jacket~O~A20A9626F1
Cropped Denim Jacket~O~9802C36C170,CE38AC7F248,54763C5CDA,14FA3A01DE,AA4567F1249,42D8992124A,F69532101A5,047798FC14E,E07ED10B24B
Cropped Racer Jacket~O~D4A9FB6424C
Cropped Thick Fur Jacket~O~E31707B11,282511CC15,0B5058231F5
Deviant Trucker Jacket~O~9A1F432C248
Distressed Trucker Jacket~O~FD25F510248,CEDF98849E,E0A53C0F134
Eris Basics Bomber Jacket~O~54B9F461251,D6D7F89BAC,436F51CC39
Eris Basics Windbreaker~O~233E9BB6251,509DF674AC,3EC852C987
Eris Elite Bomber Jacket~O~9C48837D1
Eris Elite Windbreaker~O~338F3C4F254,50DBF6E8255
Flying Bravo Baseball Jacket~O~8662D89225A,006FCBCA87
Graphic Patches Biker Jacket~O~B3D031DF239
Heart Brakes Denim Jacket~O~54E3B8B225B
Heat Zipped Track Jacket~O~476562803E,72A6B90225C
Imorol Racer Jacket~O~672BA06925E
LC Wrath Zipped Jacket~O~D5351B04260,5F672835261
Leonida Bad Luck Riders Jacket~O~6AC18EF11
Liberty City Swingers Jacket~O~E56150DD262
Light Zipped Track Jacket~O~8E427039C2
Lightweight Windbreaker~O~23509BD210C
Long Sleeve Shrug~O~7BFEB2451,5555E52495,72879F57264,A0CD7BE2265,CE54D6F0266
Long Sleeve Trucker Jacket~O~31F47325248,7BD756399E,FFCA0E8026C,6239BF3226D,A1EB6D94134,4BE7928E23A,EE016AEB26E
Los Santos Pounders Jacket~O~4200C29526F
Lucky Dice Denim Jacket~O~DC6147AB10D
Lugrats Biker Jacket~O~D76CF9181
MID Rib Knit Track Jacket~O~1D4A0E4AAD,2B98AAE7271,2A91A8D5272
Nagasaki Racer Jacket~O~7BDCC9CB273
Orson Keele Track Jacket~O~3E9A5265274
Ouizi Floral Denim Jacket~O~F19C7346248
Patriot Beer Racing Jacket~O~BE95D25E35
Redwood Biker Jacket~O~7C4CC1B11
Rib Knit Button Cardigan~O~2FFDD32927A,6237B79CAE,85CB7EC39B,539C9A6627B
Single Breasted Blazer~O~4CCBB1A819C,D2F83DFF1,A69CCBB3194,999ECB4DB1,2F83771415E,AB096E22D4,283DEC8527D,2A8310C139,C19F9B4EC1,ECAC0E87B3,4DDB4AAE3A,E4A0614F27E,B81A500535,5E35547B27F,9F11FEA033
Skull Patches Jacket~O~AC4AE78324E
Sleeveless Trucker Jacket~O~728DC191287
Slinger Trucker Jacket~O~CA39A35CF2
Studded Trucker Jacket~O~31EAA8BA156,09965812C1,23F60CD110D,BBEF3CC516A
Tristan Eaton Bomber Jacket~O~AE31274EAC
Vava Voom Jacket~O~2662C789134
Vice City Flamingos Jacket~O~C9DB210228B
Vice City Manatees Jacket~O~89A60C4028D,581509C428E
Void Frayed Jacket~O~C52F1A50248
]],
        jeans = [[
Adorn Baggy Jeans~L~0161CA1E292
Baggy Cargo Jeans~L~97B29BB9293
Baggy Jeans~L~0FB30FE752,96B69F10B1,7D8EEBA1294,CDAA0AAE248,8EC98E161E9,6227B4D3249,9903A28A24A,A27BB336295,A5AC3CFB23A,4DF48B49296,FB1D659814F,DF8DAE7524B
Discount Patched Jeans~L~A8B2D70724E
Distressed High Waisted Jeans~L~C7C09526267,EB4A5C3923A,FC5FFE6424E
Embroidered Frayed Jeans~L~566D9D6C25B
High Waisted Ripped Jeans~L~0595AD5A297,855230C4298,B274EA8B24E
Loose Fit Cuffed Jeans~L~7D92B7E0134,A0367D2723A,6A51115D25B
Nearly New Frayed Jeans~L~43BCF80B23A
Paint Stained Frayed Jeans~L~7EAF3C23134
Paint Stained Ripped Jeans~L~835E0C5E24E
Ripped Stretch Skinny Jeans~L~A0EAC6B2156
Santo Capra Jeans~L~1B95F2672A0
Second-Hand Bootcut Jeans~L~5EE07AD32A1,4A0351192A2,3E4F39A9299,2C0E1527278,777C2C0224E
Slim Fit Jeans~L~0DCF56DA2A3
Slinger Cropped Mom Jeans~L~C2BE864D267,834AC17E109,724F65C99E,8D2478DA23B,CF98200010D,C80DEEAC134,567FA85216A,EF525F7423A,81C83BB725B,FC34F93933
Slinger Skinny Jeans~L~D88C531C267,8C4CB965248,EDBD39319E,6118E2FAF2,FBFEE65E134,7C1E190C23A,97D1D07324E,8A9335F625B
Slinger Straight Cuffed Jeans~L~7AAF97D6267,8E22BEB8248,D2D5481CF2,7BD91A2523B,E4E6EC3F10D,BF69214423A,AF1C80AB24E,91A745C125B
Studded Wide Leg Jeans~L~1F413023267,9B3AA714109,C0A6F1EC156,B5F0DC8010D,898D03B916A
Used Baggy Jeans~L~A707BD6E52,2442B9062A5
Worn Frayed Jeans~L~5A0172C8278,4947D15524E
]],
        jerseys = [[
Baller 68 Jersey~T~E92BE1152A6
Bernard 54 Jersey~T~004A0F512A8
Bowery 72 Jersey~T~EF50C229142
Cienfuegos 21 Jersey~T~1D93B99C28B
Cruz 11 Jersey~T~6E2948AF2A9
Ericks 23 Jersey~T~F0863A1911B
Eris Basketball Jersey~T~E4F5D7792AC
Los Santos Corkers Jersey~T~2CBDC5D92AD
Mack Jr. 7 Jersey~T~157C3A7D2AE,F45907BC13D,131FB3CC2A6
Motocross Jersey~T~3C0B95D52AF
Peachy Chics 19 Jersey~T~9875BE762B1
Pre-Loved Topolski 15 Jersey~T~97AD64DC1CF
Richardson 35 Jersey~T~0E8EABDA2B2
Rivers 9 Jersey~T~69CA091A2B3
Topolski 15 Jersey~T~A8AB3D491CF
Trinh 27 Jersey~T~9F9374AC2A7
Turner 8 Jersey~T~84627521F1
Used Marcus 69 Jersey~T~D42E5DDDD8
Velasco 2 Jersey~T~45D40B48120
Vice City Flamingos Jersey~T~9FD42C0828B,91928F852B5
Vice City Manatees Jersey~T~B09296A61,DE5072212B6
Vice City Narcos Jersey~T~9BD645371,86881A9B2B7,CA5222322B6
Worn Bowery 72 Jersey~T~81E6394E142
]],
        joggers = [[
Bigness Popper Joggers~L~D4FE0A2623F,9CAC189FF1,CAFB753D2B8,AE5DBC0287
Broker Joggers~L~F1C856BDAD
Cuffed Joggers~L~0527B5471,81B80FB29B,9A8CA2262BA,64A91192DB,AF5A26EF33
Cuffed Sweatpants~L~99834301AB
Drip Drops Track Pants~L~E4176A572BC,AD617CECAD,B2AE078541
Eris Basics Cuffed Sweatpants~L~555FBAA72BD
Eris Basics Track Pants~L~EB17A1B52BE,82ED5162A6,DC5A043AAC
Eris Elite Track Pants~L~40BC4CFD1
Eris Origins Track Pants~L~01C54F24102,4E9CE8BE2C1
Leonida State College Joggers~L~ED458AEAB0
Quarters Joggers~L~0862E29935
Shabby Cuffed Sweatpants~L~2015500F2C2,9D8F4B052C3,449E19242C4,3265F4B02C5
Shodi Joggers~L~008EB6572C6
Side Stripe Joggers~L~9D1B8272AC
Terry Sweatpants~L~CF91278DAE,F5DB24BEAD,C36E632C43,39E0FC2F2CC,AA9A3750B0
Terry Track Pants~L~B03102971,076E31089A,E1F5E620AD
Vintage Popper Joggers~L~71B642C82BF,B91CD1802CD,F169C2192CE,725743F62CF,E7A3AE8D2D0,83E1E70B2D1
Vintage Track Pants~L~EC767F0A2D5,D5E0AF6B2D6
]],
        leggings = [[
Dipped Waistband Leggings~L~C8472009AE,080C9F9768,78F3340E41,DAC1C4FE42
Eris Basics Dipped Leggings~L~318DF2993D,68AAE0D239
Eris Basics Leggings~L~2847A5FB3D,1E38A1BE2D7,598E088739
Eris Elite Dipped Leggings~L~16243BC6AA
Eris Elite Leggings~L~A4189DCFA8
Eris Origins Dipped Leggings~L~4376966AA9
Eris Origins Leggings~L~75F8C15C3F
Fishnet Tights~L~5D61BA5B1
Flared Leggings~L~86530F362D8,7A9577BB193,D222A6D42D9,AF0960A2B3
High Waist Training Leggings~L~7D8094C91,15484226A8,BF81E2E5C2,5E278D09B0
Santo Capra Training Leggings~L~063F7DD9BE
Split Flared Leggings~L~E617484919C,3160594452,1540269A35,E1881F4220A
]],
        pants = [[
Drawstring Pants~L~1B12EA0BAE,4D784A6D1,A160F2414D,981DDFBB2DE,378FA3042DF,5EB87151C1,95AEDF412E0,6AB504EA2E1,C3F9BBD62E2,ED590E9832,3D35A9E8CD,4244B86A2E3,31C017612E4
Laced Latex Pants~L~91E61F501
Laced Leather Pants~L~2DFA57762E5,3C34F3EB2E6
Linen Dress Pants~L~E4FF680D1,47CBC3C015E,F5231E702E7,7B5294E5C1,10B0D58B3A
Motocross Pants~L~F951BDD02AF
Wide Creased Suit Pants~L~6E3733F41,972905D7194,83865E929B,5F1195A93A,03E1DF4B157
Wide Leg Dress Pants~L~227BF92119C,A86884D4194,D747629135,739B054633
]],
        phones = [[
Clef Earbuds~E~2B6BA4B21,70E4AFA7116,3EC3CB6213F,1C9106FD35,F9FDC1D733,4FC76D6945
Clef Headphones~E~FD5152D11,C645E4BB116,B45840E013F,58A3096F35,EB352E9933,6AD3ADD045
]],
        rings = [[
Assorted Thrift Rings~I~068C4C997F,F800AF8285
]],
        sandals = [[
Basic Slides~F~B3F26C1D2ED,50B825AA2EE
Bocadillos Flip Flops~F~39BA82481B3
Classic Foam Slides~F~57D015E81,C58C715F2,6117287644,0F4A84D6C1,B5EDD22241,D6C552412EF
Cushioned Buckle Sandals~F~251FEC5A1,F35708C9109,9C42DA8A33
Double Thick Strap Sandals~F~01627BEE1,8FA8187B3,B22B5D8171,DC83B23172
Eris Basics Slides~F~AFE8473F2F6,9DF6A35C1,E003A771AC,0184EA7752,0277EB315F,CE1A039E2F7,94B88FB42F8,DB941D6A15,B04646CFF1,9E0BA25A2F9,93388DE087,768CD4892FA
Eris Origins Slides~F~CDFC1171300
Espadrilles~F~0999040495,537097B22DA,184BA169309,ED004ACF30A,FC49E96215,BDE76C9E266
Fluffy Slides~F~5159B31730B
Gladiator Strap Sandals~F~3D17FFC630C,71FD69901,A0D3C73C3,4EDCA34F7F,0B451C2172,67BA550A33
H Strap Sandals~F~50CF12BD30D,9A9A265652,7641DDA25F,6310B74054,88E482EB30E,86907E3F7C
Jeweled T-Strap Sandals~F~56D5AEB630F,D5102B29310,ABD158AC311,7884F214F2,C33E0785CD,BD9BFC41312
Multi Strap Sandals~F~E185BF471,86D309E3FB,B40C645584
Pearl Block Heel Sandals~F~5276399730C,8FC8B43F1,801094C7316
SC Thick Cross Strap Sandals~F~8EA27E46317
Skinny Thong Flip Flops~F~5845B63A1,5E504B7336,7B8B7CC5318,A4B71361319,92FE34D231A,BED2FD9F3,B729FD2931B,E0B6416931C,431E063731D,D6C8334157,4BB3264150,1EBB3D7231E,53BDA77615,B96D01AF31F,943EF996D8,2842563441,0CC8998D320,CB5B5E93285,89EF93D9321,4D28A924149,317C62F4322,3A0882EC323,656ACAD0324,468412B733,7863F0C2325
Slab Slides~F~8766130532D,A201C83C32E,EB355AA22EC,6B5EDAF732F
Thick Cross Strap Sandals~F~0A01F6735F,4A32F6D0313,E59D2DAA333,D35A8925334,1C121A9360
Vice City Narcos Flip Flops~F~7085EFDE33F
Wedge Buckle Strap Sandals~F~0173250152,DC93DB3715,CFC541A6340,0ECEBFAC20A
Wedge Buckle Thong Sandals~F~F85CED51341,3E5BF95652,0B0192A254,C22E80F5342,19D7304D343
]],
        scarves = [[
Adorn Bandana~M~B129AF81D,483A60F4E,73A8B7D0F,5DF78C6E344
Adorn Tied Headscarf~M~5F5CA9D3D,2837BB8EE,3AEA60F3F,2C8CC438344
Bandana~M~F66839F9346,CE6CEA07347,F7F13D0F348,B4A5B9C5CF,BD66C7FB349,9F1F0B6C34A,E8B29E9234B
Dodos Rising Bandana~M~E40E1545B4
Face Wrap~M~CB02BF1C34D
Marcus Blake Bandana~M~816C535734F,9165F34A350
Neck Gaiter~M~F6B914EB351,196F5A4F1,222EEBD615B,FFAC26C9352,07F6B766152,EDF08352D2
Reel Neck Gaiter~M~4CF4BBD6353,41803DEF354
Tatiana Suarez Bandana~M~CA65E545356
Zkee Bandana~M~A71F1EB8357
]],
        shades = [[
Butterfly Shades~G~AA4393DC1
Cat Eye Shades~G~25AC7B5A1,4E434CB7359,01C74280358,EFDD8FBD35A
Donnie's Aviators~G~E9B982D435E
Double Bar Aviators~G~BD3CB9A035E,27723DCB364,57BF7FA635D
Double Bridge Aviators~G~7C0F552B365,854387A2366
Edgy Cat Eye Shades~G~34D89B601,88390D3D367,7496486E142
Fishing Shades~G~3C236FE21C1,7FCC43C0369,151F3F62368
Flat Top Aviators~G~E4FF315436A,1DE6A3222E,DAAA1CAA1CC,49737A3B2A6,13A38E9C36B
Fun Cat Eye Shades~G~371DA75790,A1B1FC7E36C,90335981113
Navigators~G~F161CFA1144,FF276B2C12B,09917FFC360,EACC427236D
Octagonal Shades~G~8595CA371,58B1C90636F,8B592868370,ED16EBE2371,E2B6D722372,D19134D7373,772ADDA7374,DC56D04A375,818F14D4376,D9787A8D377,4A682C73378,815E5587358,F41CFFD6379
Oval Cat Eye Shades~G~207860401,EA01734B1CC,174F4DEE87,F987925F37A
Oval Shades~G~D4ABD12B37D,C3C3AF5B35C,306788AD37E
Raul's Sunglasses~G~915E43341C1
Raver Shades~G~2FD4937A380
Rectangle Shades~G~14D1B93A1CE,9B92C6BA382,C07CE3D8383,DFBBA273384,53AAC432385,A939620736E,DD11A726142
Rimless Metal Shades~G~B13139E2389,C2F2DD6538A,A14F9A1F35C
Round Rimless Shades~G~17EB2CB0360,E5C0485B35B,2B1BD31147
Round Shades~G~9EC405BC1D8,C157CAE3392,B0692906393,4A8948E338D,25777EC038F,3E8B30E7390,DF4C7173149,CA1FC8121CC,FD042CE6394
Rounded Square Shades~G~01392584395
SC Octagonal Shades~G~3B3C8E1C87
Slab Square Shades~G~93C0E6191
Slim Metal Shades~G~634B5F5B398,2A4DED6137D,0BA6B013360,FF7B17BC386,28E6EA97399,7139FB3839A,D59310A439B,A695E5F71DC,450C22DD39C
Square Shades~G~65783CE61C8,2EED1C67F9,ECAB9B5139E,0D3EDC6739F,5146030E1C9,39EB01143A0,B215A2BA3A1,3554AC923A2,726518023A3,9607BCBB3A4,B74DAD32393,1F34C7073A5,D0DDE3A63A6,F971B4DD3A7,E52F08EC3A8,16D36FA03A9,D5EF6A6D3AA,0C4D57283AB,AD0814B33AC,22CE77AE3AD,521666153AE,A43506F93AF,814235BC3B0,27A1912C3B1,14ED5BEC3B2,501A53693B3,C8A9CFE2149,F004921B3B4,2A4788183B5,C5F74A851CC,AB96894C3B6,4B2A48653B7,59DDAAE03B8,46B43F7945,884887291CD,44584A993B9
Thick Wide Shades~G~5B5104A312B,4B22E7E73CA,AEA8AEF53CB,9C490A361CC
XL Curved Square Shades~G~973C30861,187C33143BC,6511CC323CE
XL Square Shades~G~708CB30A1,7D7ECCEE107,620315F747
]],
        shirts = [[
Classic Fit Shirt~T~9E7E7A99109,FA8E0210248,D99F400F9E,B7E3FBB9134
Cuban Shirt~T~F11C5D683D5,6BA653563DF,967D46851A5,7DE7F7D93E0,833801813DC
Ferruccio Tucci Blouse~T~55136539182
Hawaiian Shirt~T~9406A31E3D2,0300020B3ED,4F319A6D3EE,E6AC49643EF,845931463F0,BC6F388F3F1,9C36858F3F2,37D61C5A3F3,146DA4E63F4,26C6DBD73F5,DAB7309A3F6,BB2408033F7,61B23F6E3F8,D95E46213F9
Long Buttoned Beach Shirt~T~DF5269A62DA,9687D92630A,1A0E602D418
Long Sleeve Bra Top~T~4949086F3D,45E381A01,6CAC4F35419,7A6DEAB83A,1DDBB1953C
Long Sleeve Satin Blouse~T~249D1F281,48314B7541A,F92F930933
Old Flannel Shirt~T~48575D4C422,521C70D6423,76B039FD424,5CB20601425,8A8DE1B8426,2F892BB0427,814ECF3A428,016E4F77429
One Shoulder Crop Top~T~F45EE0091,B1BF5AC768,ABEFD23442A,97E3270F33
Oversized Linen Shirt~T~D4A25566AE,E6E379E8C1,B82D9C7DCC,055136C3277
Oversized Plaid Shirt~T~FEE2A9D642B,CF20CA5342C,ECA3855842D
Quarter Zip Tactical Shirt~T~122894165,24F9B9B8AA,F01CCFFF42E
Stained Shirt~T~0C66D974440,39AC33FE441,D94B7F92442
Tie Front Shrug~T~2EE664F418B,CBC49EB218D,DB0A3D3D18E,E6205369190
Twist Halter Top~T~8E967C9933
Vintage Alpha Gas Shirt~T~F40317DB29
Worn Casual Shirt~T~E044705E447,051239F9448,CF6E4EB2449,FB4E255144A,250779E333,16D3DD7C191
Yoke Detail Shirt~T~8761DA483E9,BEA4C8D13EA,E1390F0D3EC,C0DEF5CB453,45B8D964454,5FF8B2D8455
]],
        shorts = [[
Beach Shorts~L~C3EB6CFBAE,A7013327461,A6E53ACF68,9427155329,7A7F5A24C1,EB6051B8462,78AB5E5CCC,4837AD5B463
Cellerica Training Shorts~L~29C7452C468
Cross Stitch Denim Cutoffs~L~A19E6C8C23A
Cuffed Denim Shorts~L~DAF6AC1310D
Cycle Shorts~L~9EB28155470,B0E525BAB0
Denim Cutoffs~L~CDDFC841297,7E6C8EE9267,253E5C8A471,3AA10747126,FF8DA869472,779C9088298,2F86085916A,B1D0F5B12A4,F1BB0CC4236,034B989D33,C87C3A47473
Drawstring Track Shorts~L~4451FFB4D9
Eris Basics Shorts~L~38F46105A5,64943848A6,57B09E81AC,733D559AA7,2C1BC75487
Eris Elite Shorts~L~008970301,F2D0D4BFA8
Eris Origins Shorts~L~F2E9D4EDA9,1D80AA1EAD
Gill Joy Track Shorts~L~81CAB014352,57B4B72D482,07C8A034483
Heat Bike Shorts~L~2BA464B3AF
Heat Track Shorts~L~BF0EE24D90
Heat Training Shorts~L~288D9FCD30C,1D1AAA6B126
High Waist Bike Shorts~L~E81453D2A8,AF27CFAB15
High Waisted Denim Shorts~L~F8E57C47484,7D68054E485,C32C10D5486,1D9E4458C1,E7D8DA2E487,3F5507C116A,3586BD2423A,55D7557025B
Hurricane Cotton Shorts~L~8815F45422C,5ACB99C02A,AFD3D04B22D
Lounge Shorts~L~4D2F8765193,DF872C16135,605325CC39,5BF924F8AD,B19AC85AB3,C267F1D49B
Old Denim Cutoffs~L~38BFC3AD490
Open Denim Cutoffs~L~7010264D267,1B72FD10F2,EE2CA28423A
Paint Stained Cutoffs~L~CEC146D110D
Pajama Shorts~L~EB09BC87491
Pre-Loved Denim Shorts~L~E4F45301248,9BDB423429F,C2CD0EB323A
Pressed Crease Chino Shorts~L~D7E4213A1,EDA64CBE493,49B004D4194,D7F9216896,EDBB4CEC27D,5A6ACBE2B2,53AD3617B3,44ADFACC197,223335D7198,12218DA43A,36E85F41494,82E6EF3133
Retro Crevis Track Shorts~L~7B4B6DAA2A7,16A82461F1,345A5FC5122
Ripped Denim Cutoffs~L~7E53A5F7134
Ripped Leaf Denim Cutoffs~L~8C014152499
Santo Capra Lounge Shorts~L~DAE69AF9BE
Second-Hand Track Shorts~L~08D808C149A,ED6B51E849B,DFC6B69F49C
Seersucker Lounge Shorts~L~94DC8FC6DC
Shodi Track Shorts~L~6C933D4F11A
Short Cargo Shorts~L~CD0D822CC8,3765D6DF1,6E0DC30E245,13788DE516E,2530327449D,F5F852DD49E,4544717C496,23FD2EEE497,5CD4209BD2,8126E94049F,EA653BB714F,D7AF164B4A0
Short Cutoffs~L~DA92F3D710D,045CC76A23A
Side Stripe Track Shorts~L~AB51FB35AC
Slinger Wide Leg Shorts~L~3D3B8117267,31656AEC248,EECF8B979E
Stained Denim Cutoffs~L~D0E8010223A,C45267D725B
Swallow Cycle Shorts~L~6845B4081
Track Shorts~L~5FBE6413AC,E83BF50887
Vice City Flamingos Shorts~L~C28BA9A828B
Vice City Manatees Shorts~L~1F63E35F28D
Vice City Narcos Shorts~L~AF0D42461,C1D7E7DB2B6,13DACC4D4B2,D1F29AF713E
Zipped Leather Hot Pants~L~07393E686F
Unnamed F9036ACF~L~F9036ACF0
]],
        ski = [[
1 Hole Ski Mask~M~44F79A154B3,E1DF5AC91E7,21D9D3DE1F,FBB7879A4B4,D27FD67A4B5,9F80B78E4B6
3 Hole Ski Mask~M~39189A554BA,652172D242,4A623CE84BB,A726766F4BC
Bigness Ski Mask~M~0F9EAF6834
Marcus Blake Ski Mask~M~222545BD4BD,C5F31C124BE
Tatiana Suarez Ski Mask~M~E971E30F18F
]],
        skirts = [[
Cargo Mini Skirt~L~B614F9431,715F6FD5DA,528F3235DE,24CC56B014E,3421F55B14F
Cutoff Mini Skirt~L~39293480195,99A87415294,06FB5025170,840F48AC248,40F542B0DE,8D655B8F1E9,601680F2249,7E24BD0E24A,31B9A43915,EAA6161324E
Drawstring Split Maxi Skirt~L~510245BA18B,301503E018D,61F0E797190
Fitted Mini Skirt~L~AC75D41A9C,51009D319D,C7008A77D5,5F4739BED6,F3F16310107,BAD170D14BF
High Split Maxi Skirt~L~0DB1F7244C0,C7C4EB4B419,DF709AA2281,169288E94C1,2BEEB3A13C
Jersey Mini Skirt~L~5D97F5154C2,9A006DF91,8BAF51574C3,EC4C928042
Mini Skirt~L~D0C60D9E38,C33772854C4,356DD6EC4C5
Pleated Mini Skirt~L~6393B6741,4A1303A3194,890001504C6,9C0DA76B4C7,B4CED8ED197,D24B93E6198,C7917E72494,51D612F933,7F4BEDE44C8
Ruched Drawstring Skirt~L~2819E73268,00AA985442A,1627434DCB
Short Sarong~L~B348C5621,A15C218915,D6A68C254C9
Sports Skirt~L~94A5A47A2BF,D6C229FA4CA,1942ADB22D6
Tailored Pencil Skirt~L~B382B1C519C,A425130A1,D5FFF6BF4AD
]],
        sneakers = [[
Aged Eris Rook 1 High~F~402A97EB2A7
Basic Cross Trainers~F~FCB824134CC,C11529281,2CAD880B33
Basketball Low Tops~F~43ACF15D4CD,F6425DA14CE
Canvas High Tops~F~B0C4A5B6AC,DC09F6584D0,BF613D074D1,82B6C3C34D2,2C4C9CC415,C92F50A34D3,02C049AC4D4,E5A5098E4D5,66778B354D6
Canvas Low Tops~F~C48F8C9D4D8,954A2A9FAC,DC18BA8F4DB,89B8886B4DC,095094FE4DD,EF87E16D4DE,190FB59C4DF,977BA3F14E0,2168464D4E1,D5E42F464E2
Canvas Slip-Ons~F~BE23CDB24DB,A86DA2464ED,32ACB6EE4EE,16E1FF594EF,051F5BD44DD,206F127315
Center Seam Sneakers~F~AB0521626B,4A075F584F0,8B3161AB4F1,2582964F4F2,C5D5C78C4F3,F75B3A0D4F4,53C872DA4F5
Classic Athletic Shoes~F~93753F514FD,EF3076C64FE,F428B0CF4FF,1826846D500,7E861573501
Classic Athletic Sneakers~F~641A2361502
Classic High Tops~F~B02D5FF02ED,52DDA5526B,610841A7291,2DBB5B06505,8A709477506,751569C1507
Classic Low Tops~F~55631FA52ED,635BBB9650D,9AAEAA3F50E,B010550250F,75AA603315,7D1B54B934E,6090A9A8510,7D66635387,0B1A55554C,0FA407D0511,732C4EDF512,63EBB062120,BE5DF19D507,30FFD387513
Classic Running Shoes~F~F1402EF31A2,DE39C9AF514,7DC4B661515,D00E5AF3516
Classic Running Sneakers~F~D441E8BC519,F0136C834E1
Classic Sneakers~F~3009898D4E1,19182E6551A
Classic Tennis Shoes~F~3EED04C06B,4B47264C528,35F1FB9E523,BECE09BC524,8C9A28F1529,7E578C6C52A,B5DDF7D852B,109530E552C,D078AD1152D,27A35F0152E,D4526D764E1
Cross Trainers~F~E37BE0A752F,5BEE99CB530
Cushioned High Tops~F~D04453292BF,7E7FAF99531,4C03CAAE4DD,1AC4682C4E1
Cushioned Mesh Runners~F~18451689109,FCB8B64425C,303EEB34535
DWNPLY x Eris High Tops~F~AE51F438BE
Eris Basketball High Tops~F~9A6B0F8653A
Eris Cushioned High Tops~F~09927BDE540
Eris High Tops~F~2561D313EB,7524728F541,ECA2E192542
Eris Rise Low~F~12411621544,1D012BA1545,FF627064546,A228B50E108,F5A55CEA547,0099F1EF548
Eris Rise Low Basics~F~B594D9A6A5,D1B891F1A6,DE68AB51A7,C6EE7C5987
Eris Rise Low Customs~F~7CDC6B56555,8D980CCD558,A32434BD556,00A7EFCF557
Eris Rise Low Elite~F~1B52A524559
Eris Rise Low Origins~F~0A2002BF33
Eris Rook 1 High~F~5FB55F08AC,4E90BCBF55F,4816A7BF560
Eris Rook 1 High Basics~F~965DCC54A5,BACC9539A6,49A932EC561,A52369DFA7,80A3A0E087
Eris Rook 1 High Customs~F~E7BF6716562,9878C88653E,7504019D149,8AB62D0187
Eris Rook 1 High Elite~F~6029DFED1
Eris Rook 1 High Origins~F~6DEB7B7033
Eris Rook 5 High~F~6976BD84178,E77239791CF,854E5478AC,6AFE2BFF4B2,6732B7EC563,D4E933B955D,52B9900A564,2C18C2C937A,104F0B36122,428CEFB1548,204BAB2F565,ACAB43EC566,850E74B3567
Eris Strife 360~F~8BCC246A569
Eris Strife 360 Basics~F~32DF728EA6,549AB604AC,102F2D2EA7,23F7D4BF87
Eris Strife 360 Elite~F~47829BD41,B051ED7556A
Eris Strife 360 Origins~F~78CA7E6333
Eris Strife 90~F~BD96D27B6B,6947A9D2571,078FD908572,CFB176B056B,7B094D5556F,2DF5B33387,AE20338E573
Eris Strife 90 Customs~F~3F905668574,D94A89DA575,EAF02D25576
Eris Strife 90 Scribble~F~F9EA3DBD55A
Eris x Lobsta High Tops~F~820C0C6633
Heat Cushioned Runners~F~4767F4CE4CD,8BCB7D9021E,1E32A2602D9,59B59965528,3CA9DF522A6,108106FD577
Jute Tennis Shoes~F~68EE619A82
Le Chien High Tops~F~3F1D7CAAAC
Leather Low Tops~F~BA8A6A0E583
Light Cross Trainers~F~18F4A81F585,FEE273F71,27B7C5A5586,D3F21E1722B,D1ED18A953D,F07CD72C587,E25ABAE8588,F0A1D77A589,FEC773C558A,8BAD8D9358B
Maleek Rivers Runners~F~5AFD42C958D
Mesh & Rubber Sneakers~F~2385115E1,8F7AE9481A2,34FCB44D27F
MID Canvas High Tops~F~612A8E72572,96F7F21D122
MID Canvas Slip-Ons~F~80282E1058F,B193AEB115
Modern Classic High Tops~F~9BA3B5B5AC,99D733443C
Pointed Toe Court Shoes~F~900E2E4465,81E911FA95,E89C5F5F592,AC9BE75F438,4CDFA7E87F,8A18FA6C155,03A51574204
Retro Canvas Slip-Ons~F~ED64AD7F223,D70D80D122F,54C57C1733
Santo Capra Cushioned Runners~F~94D10F9B1
Scuffed Canvas Low Tops~F~09ADD53259E,17EC71AF22A
Second-Hand Classic Sneakers~F~509D9C5359F
Sessanta Nove Court Shoes~F~F5ECFA0084
Sessanta Nove High Tops~F~2D51DA3B5A0,2CCAD80515,439106B94E1
Sessanta Nove Tennis Shoes~F~EAB7618EAC,3793FB465A1,180EBC3C4E1,5AB4C5275A2
Suede Sneakers~F~5B06807015,4752D8F915D
Tiger Graphic High Tops~F~8958111E5A6
Ugglies~F~FFCBFEB4165,FF0AFD12FE,7B30F55C4E7,00EC00D4AA,EE89DB08D2,0D929A4115,125FA3BB5AB,696351C15AC,D527A96C5AD,2419472E33
Used Low Tops~F~42D877381C0,1A4C297822A,67FEC4DC5AE
Vice City Flamingos Sneakers~F~A684AEF628B,0383BB785AF
Vice City Narcos High Tops~F~D17E3A9413E
Weathered Eris Rise Low~F~D940A3415BB,7BE4E873A,807171A05BC,CF958FEB5BD,58D69CA35BE,75AF5C1C5B0,870F79145BF,641EB8FB5C0,BCF8EAAE58B,8E268CF65B9
Weathered Eris Rook 1 High~F~1EF251F75C5,92E3BA345C6,826A18E55C7,A1A9D7C05C8,E9CA67A85C9,CD51AEB75CA,D7C2C3995CB,BB850B1E5CC,AF6F734B5CD,85271EBB5CE
Weathered Eris Strife 90~F~63550D415CF,4BF1E1DB5D0,785DBAB25D1,2F6628C45D2,3D9745265D3,6A1C1E2F5D4,7199A9CA5D5,21308C595D6,87515899575,948F73155D7
]],
        socks = [[
Plain Sports Socks~S~12510F4533
]],
        sweats = [[
Basic Sweatshirt~T~324745AD1
Crew Neck Sweatshirt~T~9F4B1FB35EF,8D0C7B365F0,6728353E5F1
Eris Basics Sweatshirt~T~60DAA9EB5F2
Eris Elite Sweatshirt~T~D6E9C9945F3
Eris Origins Sweatshirt~T~C370F5392C1
Hotring Sabre Sweatshirt~T~0E328364109
Key Lento Sunset Sweatshirt~T~1CFC20F768,6897B24D29,2F393D64AD,797659DA41,7AED56F830,11D90AA1B0
Leonida State Sweatshirt~T~42A26C336D
Liberty City Beavers Sweatshirt~T~0BB17D985F5
Liberty City Wrath Sweatshirt~T~201CA7285F6
Ocean Beach Graphic Sweatshirt~T~4F088647AD
Old !Aye Papi! Sweatshirt~T~979197581F
Old Flying Bravo Sweatshirt~T~EA7FCAD790
One Shoulder Sweatshirt~T~D2970B645F7,E02826865F8
Onguard Fleece Sweatshirt~T~CAE9BF6A30C,212DA37AAE,FDDA0E89AD,1DBA9C942CC,70F18A4EB0
Puerto Del Sol Sweatshirt~T~996C190F5FA
Quarters Sweatshirt~T~4427EEBD5FD,D6309C52B0
Retro Flash FM Sweatshirt~T~05AAF38D1F
San Fierro Football Sweatshirt~T~B96F5915600
The FIB Did It Sweatshirt~T~97F597B84D1
Trickster Sweatshirt~T~54DB90A5604
U.C.L.S. Sweatshirt~T~324ECB8C605
Vice City Graphic Sweatshirt~T~A996BAFA1F,BB515E6FAD,11BD0BAD33
Vintage Taco Bomb Sweatshirt~T~72314C98AB
Worn Vice City Sweatshirt~T~84007036AD
]],
        swim = [[
Skimpy Hike Bikini Bottoms~L~1DB460C5B5,B6BA92D3B6,8770378F4D,A4E5727999,2324EEF2B8,741290D44F,989459D79A,4651B5539B,D888D9BBA1,341810E033,0F85C468B9
SN Tied Thong Bikini Bottoms~L~E7097C92BF
String Thong Bikini Bottoms~L~5DDA37FCD3,2B21528B37,07110953D4,77EEEC259C,F85B6D009F,395AEDE6D5,E23A40BEA0,478F0B66A1,41197E7BA2
Thong Bikini Bottoms~L~A0BB721B1,B31B16DE37,69318308C1,97885FB515
Tie Side Bikini Bottoms~L~2F146A8D91,65EFD84792,3CC685F593,E24DD10194
Tied Thong Bikini Bottoms~L~50724F1E1,F0EC9058B7,7A49A2CC4E,6C1C06719C,178E531F9D,03A335C5607,D4FFD87F608,5EA4EB83A1,33C695C7BA
Unnamed AD9D1171~L~AD9D11710
Unnamed E6756D72~L~E6756D720
Unnamed E78D82F5~L~E78D82F50
]],
        tanks = [[
247 Big Chug Tank~T~EDB94A3199
247 Chuggernaut Tank~T~1A2FC3F7609
247 Emblem Tank~T~3E57022933
247 Logo Tank~T~08A59DBBC9
247 Retro Emblem Tank~T~65B0DAE8C9
247 Road Sign Tank~T~164B3906D8,F44EF83233
247 Truck Tank~T~0AB324FE33
Ahol Zip Cropped Bustier~T~0AA403FF13F
American Aromatherapy Tank~T~4D8E2AB3FE
Ammotional Support Tank~T~35F9E7F1C8,0616882B7,193C2E769B
Backless Halterneck Top~T~84807AF71,A0FF33F82F,9245968533
Backlot City Cropped Tank~T~D2240E191
Baldur Tires Tank~T~7008E58C60B
Basic Loose Scoop Tank~T~243A54E46C,228AD49D60C
Basic Scoop Neck Tank~T~D1B059AA6C,5768E64160C
Boned Corset~T~45A54E8695,2585B8F8194,A33189A160D,6814936460E,9A5477E310D,88A1D47E23A,5A0A2204197,7E95EB1B198,9C7AFC34470,71004FF0494,1F6A821160F
Broker Cropped Tank~T~408AEAB1AD
Clasped Cropped Bustier~T~A757C504610
CMD+CTRL Smoking Barrels Tank~T~EAE153491,20B4BEEF611,FD0EF7A433
CMD+CTRL Tank~T~BB7CAE5B9B,C64DC3FD33
Crew Neck Tank~T~57CD8B52613,89386E27166,4CD97562F2
Cross Front Halter Bra Top~T~8E90803F4C0,2E253F6E281,FA77580B615,D70991303C
Deep Halter Neck Tank~T~C8FFBB71B8
Deep Halterneck Top~T~3FD9A92BCE,81C39E1968,5C80E275CF,4D4A440815,47E63940616,BB461FFECB,2474F25AB9
Donk & Palms Graphic Tank~T~73694289126
Dynamix Fitness Tank~T~A30A4B8E617
Floral Stencil Cropped Tank~T~CA8A277961E
Gill Joy Graphic Tank~T~DFAC8AE9193,EA92ED21AD,E920DC0B30
Halterneck Crop Top~T~F45916901,0220B21F99,2532F80B2A,F7911CC8620,1546D86B33
Henley Tank~T~DB01E4894C2,E92280CA1,59A572B54C3,F5D31A3F33
Island Dreams Tank~T~9FD152A4AD,38AB0F03621
Kerosene Tuesday Cropped Tank~T~EBBAC146132
Key Lento Palms Tank~T~A4A24F961A4,F65BF30833
Lady Gun Tank~T~5A23474D2BC
Layered Bralette~T~B9D0A8923D,CE4F518F1,AB8E0C0D39
Leonida Mermaid Tank~T~8BCE02861,C9667DB62A,9F20292AAD,B718D91B41,6627373D30,ADC24CF833
Mud Club Girls Tank~T~A76CB8ABD2,B5EFD5B1AD,C4D5737C1A3,FC7C62C9D1
O-Ring Zip Cropped Bustier~T~7833198623A
Ocean Beach Graphic Tank~T~CB769D3EAD,3906F85D33
Orson Keele Cropped Tank~T~B613D9AA2B4
Phil's Ammu-Nation Tank~T~0E9AD496FE
Pre-Loved Pussycat Tank~T~C0DF2E14625,4DFF7C27626
Rampageous Graphic Tank~T~9ED3195C1
Santo Capra Halter Bra Top~T~C1AD6678628
Satin & Lace Strip Cami~T~6B7CC48A1,8B2803E42A,5941A17C170,E2B532FD107,556E986E33,D8001D9387,A1BEB27960F
Scoop Neck Tank~T~A8A355681,994568C1245,9D52BF35109,002530C0AB,8B02CC3C7,7AF22C1B32,56D431CB33,95CCC8A7325
Second-Hand LCU Logo Tank~T~CEAC2D03193,B57B5A6C33
Seersucker & Lace Strip Cami~T~F5D52F60B,B49856C4DC,A245D86B629,B28949E033
Shodi Cropped Tank~T~0CB4DC5BB0
Simulating Person Tank~T~578B36611
Slim Fit Tank~T~54F845861,62D2E13B33
Slinger Logo Tank~T~0CED55CD1,7F661784625,6EC569AA33
Slinger Tank~T~A8BEC6FE1,D3B71C60AD,6B04349F33
Steel Horse Graphic Tank~T~24AA250C611
Striped Cropped Tank~T~1E35C36862A,A3EA7CAB55A,A23F0E0B62B,A58C1D15131,10A46AD862C,41C88AC562D
Studded Denim Bustier~T~7FB375C0109,6332BCBF156,50F4184210D,6D81D15D16A
Tanned Tushy Tank~T~27B839442A,9E8A50FCF8,42606FB8AD,369E571041,4365F09F30,52B0905033
Te Calmas o Te Calmo Tank~T~2F70EE7933
Thick Strap Cropped Tank~T~056AADFA226,283AF39A5F4,19F1570761F
Thick Strap Tank~T~CE4E989C6C,FF1D7A39600,5C1FA70862E,E0723CE3623
Thin Strap Cropped Tank~T~18CD978D3E,B336B86A131,CD418E9833
Tie Dye Cropped Tank~T~EA64692037A,DD11CE7B122
Track Marks Tank~T~1502A7A31
USAce Cropped Tank~T~E0E0AB9233
Venus Fitness Tank~T~677AD54433
Vice Beach Tank~T~ED169062AD,E6E8542162F,91E7AA2133
Vice City Graphic Tank~T~D542B0D61,7172E9341A5,7AEF056833
Vice City Outline Tank~T~40C61113630,45A8929C631
Vice City Stylized Tank~T~03CA8EE11D8,56813C89632
Vice City Tank~T~274984CB1,AA46DBD7109
Worn Lazer Force Tank~T~C7E5FF5C33
Zenith Tank~T~0EA9A3A325C
Zip Cropped Bustier~T~54B8982752,23E8368B195,75FF14EA14F
]],
        tshirts = [[
247 Big Chug T-Shirt~T~C2896A701A5
247 Chuggernaut T-Shirt~T~7B585C0F33
247 Retro Emblem T-Shirt~T~640DAD7A33
247 Road Sign T-Shirt~T~A8D13700C9
247 Truck T-Shirt~T~0156E932109
2Hype Boyz T-Shirt~T~EE8FED89634
777 Crop Top~T~C7FFB6A31,D64ED34117F
AAA Cat Crop Top~T~2B7F90FF33
AAA Cat T-Shirt~T~5918C76E1A5,06F3A32535,134B3B9833
AAA Presidents Crop Top~T~129D5F2B1,4793492633
AAA Tiger T-Shirt~T~65C860916C,651F5F3FF8,37A0844233
Adorn 52 T-Shirt~T~1B8CFEE068,E556927417E
Ajax Gym T-Shirt~T~CC4C41A76C
Ajax Gym Twist Crop Top~T~B3BA75F5AD,C0E6105060A
Alpha Gas Graphic T-Shirt~T~720809FA590
Alpha Gas Logo T-Shirt~T~DA5ADAB24DA,7F35245433
Alpha Gas Slogan T-Shirt~T~1FC4E41D3B6
America T-Shirt~T~67EA713FFE
Anna Rex Crop Top~T~A6EDF990D9
Baddie Athletics T-Shirt~T~4C5414FEAC,5A86B163637
Barracho Graphic T-Shirt~T~A13BE3E1C1
Basic Crew Neck~T~EB5F1085226,51125BEA638,FAB32F2D61F
Basic Jersey T-Shirt~T~AC9924166C,9ADB809BF0,FF56C9902F
Bass Town Crew T-Shirt~T~D84EC107639
Big Daddy Bass T-Shirt~T~111BB2A063A
Bigness Bra Top~T~A3D061D41,5F75D91815A,3AFB102335,49B92D9F33
BodyCheck T-Shirt~T~4D3B834633
Bravado Gauntlet T-Shirt~T~2716B38D61F
Brave The Wave T-Shirt~T~C667978660C
Capri City Jackals T-Shirt~T~5A5F98F2223
Cellerica Crop Top~T~8A534493468
Cheap Crew Neck T-Shirt~T~CF3984F82BC,30FC4BB490,2338302CD1,87A8790B3B6,E487AF94B0
Cheap T-Shirt~T~2CB6E42763E,FAEB009063F,C87F9BAA640
Cherry Popper T-Shirt~T~E1EFADAC122
Circles of Hell Top~T~2520B057131
CMD+CTRL Graphic T-Shirt~T~31E6AF8FFE,C8615BA6AD,DA23FF2B33
Cobra Marital Arts T-Shirt~T~4F5E249B61F
COC Snake T-Shirt~T~317F783CAD,03CE9CDB33
Cone Castle T-Shirt~T~0F7232CA33
Crash Out Cartel Crop Top~T~3938AC71AD,565566AA33
Crystal Wave Graphic T-Shirt~T~5A0AD580AD
Day Dot T-Shirt~T~6BCA465333
Dig The Truth T-Shirt~T~93A2B68C223
Disclose This! T-Shirt~T~EF39483F107
Dodos Rising Crop Top~T~A3FA5C0935
Drawstring Crop Top~T~8B8129221,F655A72F4C3,33E37B00193,01A6168660F
Drip Drops Card T-Shirt~T~8AE7A9B31A5,5C92CD0635,780483ED33
Drip Drops Grillz T-Shirt~T~6F6EF2BE33
Drip Drops Script Crop Top~T~86BCBFB890,875340E5AD,BCC0ABB333
Drip Drops T-Shirt~T~81340D201,8DA025FCF8,8F55A96333
Drip Drops Tag Crop Top~T~97EEE21C1,D220D673645
Drip Drops Tag T-Shirt~T~412D163BAD
Duck Souped Customs Top~T~2CF677CA1
Dump Him T-Shirt~T~2928C694AC,D5CE9FE114B
Euphoric Graphic T-Shirt~T~580978F961F
FAILE Crop Top~T~59BBDA1933
Falco Ammunition T-Shirt~T~E7671A9DCC,9E36883133
Frontier Golf T-Shirt~T~8EC107501
Gator Howling Moon T-Shirt~T~78EB01211
Ghosts & Glory T-Shirt~T~03DAD3781
Handgun Diversity T-Shirt~T~63D6128D1,111D6D1DAD,758FB60033
He's My Swolemate T-Shirt~T~9EBEE37B1
Heat Classics T-Shirt~T~90F627FAA8,337930BDB0
Heat T-Shirt~T~951DD6B6126,A0B4C476AD,5FFD9AFB2F,C8306AEE43,FA5941A6B0
Hollow Earth T-Shirt~T~815511F16C
Hurricane Crop Top~T~2CFDE87E64E
Hurricane Slogan T-Shirt~T~6491111F651,09E45B8F652
I Love Latinas Crop Top~T~617AD17B33
Island Dreams T-Shirt~T~A9C764DA45
K-Chat T-Shirt~T~CF232F9133
Kenny Brewster Parrot T-Shirt~T~0DFE40901
Key Lento Palms T-Shirt~T~AD91FFC118C
Key Lento Shark T-Shirt~T~977B16941,7CDAE15429,A534B207AD,5CC6A01441,12C90D3230,C9B17B0033
Killtelligence Provisions Top~T~4EEC03ED2E3
Killtelligence Tank Top~T~350720461F
Leonida Cocktail T-Shirt~T~D04087021,DE0F229FAD,3B93DDAF1A5,F3954DAF41,4945791230,72ACCBE033
Leonida Cocktail Top~T~DAE4D010B0
Leonida Flamingos T-Shirt~T~5A5A98ECAE,6C0E3C4F109,C106E63FAD,93BC8BAB41,76D051D730,8941F6BA590
Leonida Flamingos Top~T~92CE3FE4109
Leonida Lovin' Crop Top~T~8F342CE9649
Leonida Mermaid Top~T~88DE2C38DB
Leonida Sunset Palm T-Shirt~T~992397A1656
Leonida Volleyball T-Shirt~T~A18A0EA56C
Leopard Star T-Shirt~T~B6D766D71,132AA2AC33
Liberty City Swingers T-Shirt~T~16CBA42D107
Liberty Rock Radio T-Shirt~T~D22E35ABC1
Lily Graphic Crew Neck~T~31C8DF101,C40C8399F8,D5C2270433
Long Sleeve Crop Top~T~EB28698F1,389B0473658,C0AF643D659,D39A8EDC65A,3D676B9565B,D9540E9C65C,B41CFB7915,7DC78DAF180
Long Sleeve Top~T~860942011
Los Santos Pounders T-Shirt~T~1E11516033
Lost Alien Top~T~F7590C9065D
Lure & Reel Shark T-Shirt~T~EBD2B7D5AD
Marshland Animal Park Crop Top~T~A6DAF966660
Mesh Long Sleeve Top~T~0FC8E5361,821F49E1C9,32682A74661,93DDED5ECD
MID Disco Ball T-Shirt~T~93F2210D1,A4A7C27833
MID Pool Balls T-Shirt~T~FF90F3651,921A1D5D33
Millport Beavers T-Shirt~T~B3EE09452CC
Mr Enigma x Peewees T-Shirt~T~20616232122
Nauti-Gal / Dirty Buoy T-Shirt~T~F9E6DB66613,19D81D6C1,BBF8DF8F68,9C6AA06FF8,8EA304E0AD,EC263FE541,6C053C4133
No. 04 Raglan Top~T~447C6F0E665
No. 09 Raglan Top~T~7C665EE1666
No. 13 Raglan Top~T~D2D10BB9667
Ocean Beach Graphic T-Shirt~T~A5FFEE511,704182D533
Ocean Beach Graphic Top~T~2DAA75CEAB
Old Loose Fit T-Shirt~T~DC3247AE6C,ADBCEAC0D9,376B7F3FC1
One Shoulder Bra Top~T~337896DB42,45C3BB71C2,9D0869FD33
One Shoulder Ruched Top~T~876C20C03
Orson Keele Crop Top~T~391EA471132
Pair of Cherries T-Shirt~T~04D806071,30AF5DB533
Pajama T-Shirt~T~0DB60FAF491
Peyote Print Crop Top~T~66155AAC63C
Phil's Ammu-Nation T-Shirt~T~E781F5001
Pisstol Pack'n Graphic T-Shirt~T~B0652C8E1
Pre-Loved T-Shirt~T~8B3649F46C,14B2719F66B,037C984366C,F5B2FCB466D,0B59A7FD63E,C30FDF1B63C
Quarters Crop Top~T~DF4070B2B0
Quarters T-Shirt~T~C35882A166E
Quickscope T-Shirt~T~15BD7749F0,03FBD3C69B,822F501F157
Ranch Graphic T-Shirt~T~3245ED89638
Real Dimez Photoshoot T-Shirt~T~EC4D24871
Real Dimez Rap Top~T~A06CDEB933
Real Dimez Script T-Shirt~T~DB8D83081
Reel T-Shirt~T~649E5723353,BFE2EFF266F
Retro Island Crop Top~T~722872D6672
Retro Menslaughter T-Shirt~T~080C744961F
Retro US Airlines T-Shirt~T~3ACC2404223
Ringer T-Shirt~T~B04C2D10676,011D5983107,BEE5F599677
Ruched Strappy Top~T~19C0BDA9678
Rusty Anchor T-Shirt~T~A3A7589A3D
San Andreas Knights T-Shirt~T~D65E5A1533
Santo Capra Crop Top~T~5DF2CDCAAC
Scarf Crop Top~T~676C52CC679
Scorpio Nipper .38 T-Shirt~T~F91FBE0E1
Second-Hand Crop Top~T~52D86D764C3
Second-Hand T-Shirt~T~8D1AF9855FE,A901B152226,BA7D544961F
Shodi Crop Top~T~AD3C0CAAAD,8EAD57592C6
Shodi T-Shirt~T~0868019C33
Shoot First T-Shirt~T~7DC09CEB33
Slim Crew Neck T-Shirt~T~E7694A4A1,65AFD13E4C3,F9A7EEC7128,75D86806157,36F3622933
SOB T-Shirt~T~FBF8DD4A1
Stacha Logo T-Shirt~T~F72C361F1,4109C9D967F
Stud Outline Cropped T-Shirt~T~7BA5A3001,D17E4EB433
SuperStar Cafe Crop Top~T~97345A1D685
Take A Bite Crop Top~T~7A820385600
Tanned Tushy T-Shirt~T~244052122A,00E06EBFC1,0A9B9EC9AD,1AFA3F861A5,784DFA2C41,C1778C7E30
Tatiana Suarez Crop Top~T~21476931CD
Tiger Eyes T-Shirt~T~F31F7A17686,14309C00226
Twin Shells T-Shirt~T~BA020F3F1,45BC150529,5695B6B8AD,3BD201351A5,4E0BA5A841,A9115BB233
Venus Fitness T-Shirt~T~DE5AE5C41
Vice Beach T-Shirt~T~36FB904AC1,9D875FA062F
Vice Beach Top~T~21FC5E7233
Vice City Flamingos T-Shirt~T~6CCD67711
Vice City Graphic T-Shirt~T~8B833870688
Vice City Graphic Top~T~1EA35B241,BF7E997833
Vice City Leonida Crop Top~T~DD6D4EF21,8B9E2B5133
Vice City Manatees T-Shirt~T~823D0615C9
Vice City Narcos T-Shirt~T~9282466E60C
Vice City Ocean Beach T-Shirt~T~75D3904533
Vice City Outline T-Shirt~T~72FF89BD68A,E2F5EA8833
Vice City Stylized T-Shirt~T~493A34C768B
Vice City Stylized Top~T~058AA8F31
Vice City T-Shirt~T~26AB6FAA1,4B393B052A,1469CB2768B,825226F6CD
Vice City Top~T~782D8AD72A,AE62F741B0
Vice Vinyl T-Shirt~T~B221C9A11
Vintage Colorblock T-Shirt~T~BB523B332AF
Vintage Heat T-Shirt~T~DAD619DD223
Vintage Hinterland T-Shirt~T~5F6B6A8868C,349714E068D,991D5DEB68E,425DB06D68F
Vintage Sphynx T-Shirt~T~D8D0AB2A495
Vintage Striped T-Shirt~T~DA69BF8A690
Vintage T-Shirt~T~8E55AAE715
Vintage Tiger T-Shirt~T~AC3F730F458
Void T-Shirt~T~E16256AF6C
Watson Bay Crawfish T-Shirt~T~C46EAA46EF
Western Motorcycle Co. Top~T~B217020D1
Western Motorcycles T-Shirt~T~F3BB7B6144
Wildland Zoo T-Shirt~T~B86A021F45
Worn Cinched Crop Top~T~CA16C8601,CCE4D608693,E6BB01A8E4,78E025F4AD,938CDB4D191,A5C67FC0694
Worn Kenny Brewster T-Shirt~T~4E880BB2695
Zenith Slim Fit T-Shirt~T~B74A17A33F
Zip Striped T-Shirt~T~2877DBA9696
Zombie T-Shirt~T~4C56ADAE6C
Unnamed 7B0E2420~T~7B0E24200
Unnamed 88BE361A~T~88BE361A0
]],
        watches = [[
B&G Ark Royal Ashore~W~4A5C93B669A,5BEE36D969B
B&G Ark Royal Ashore Chrono~W~7B0F8C4A69C,98D147CD69D,89072839698
B&G Ark Royal Quantum~W~D05ADC096A0
Bangle Set~W~887BDC267F,141147A285
Beaded Bracelet Set~W~481CCCC96A1,156574EC6A2
Chunky Beaded Bracelet~W~7BAFD7226A3,9D359A2D6A4,8B6B76996A5
Chunky Wood Bead Bracelet~W~4275E4AF6F,543C083B71,69F233A76A6
Crowex Ambassador~W~D9BFE3811AC,7DF8ABE86A7,0F864F0D6A8
Crowex Ambassador 'Breakfast'~W~FE46AC8E6AA
Crowex Octane 'Elite'~W~147077F435F
Crowex Octane 'Midas'~W~1CCF08BD1AC
Crowex Octane 'Plutus'~W~2C0127216AA
Crowex Submerge~W~1DBC24AC6AE
Eraso Analog Watch~W~06CDA1E657E,4F490BF66AF
Novak Laurent Alcazar~W~B0319C826B0
Novak Laurent Argonaut~W~2D4CF8676A9
Novak Laurent Haute Grandeur~W~1FAA94016B5
Takio Digital Watch~W~CF773D5A1,79BB107BBE,BDB599D7B4,5E23594C6B8,AD94782D9A,8BE8B4D6176,D939CF7FCA,D7054BE61A3,E78A6C206B9,9C5E55C185
Torque Bangle~W~C80F00CB177
Triple Bangle Set~W~6E3749807F,8018ED4385
]],
    },
}

-- Ready-made outfits. A line: name ~ the character it is from (model:outfit, empty: shop clothes) ~ what it covers + item.look, ...
Data.OUTFIT_GROUPS = {
    { id = "military", name = "Military" },
    { id = "hood", name = "Hood" },
    { id = "gangs", name = "Gangs" },
    { id = "tactical", name = "Police & Tactical" },
}
local OUTFITS = {
    {
        military = [[
Jungle Fighter~~OB54B30F4,T5353CFD1,LE74CC9DC,FEDD2AB63,H594D7B7A
Desert Patrol~~T3C8B6AFF,L97EF550E,F28179FEC,AA51741F8,H2900AE77,M0EFB4F91,G67BE753A
Night Ops~~T6E7F7BAE,L436606B6,FC906E1C8,A2A434C52,ME05B6C78
Woodland Soldier~~T9319F3EA,L8D1213B0,F8CD5D915,A03FC7FC1,HFDA37374
Digital Camo~~T026C6543,LC2087F54,F0284D4C7,M7F47B02C,HBA946B3F
Tiger Stripe~~T410C2B42,LCC0ED340,FC906E1C8,A2A434C52,MBAE12188
Veteran~~OE84696DE,TE57B4E08,LE929A20B,F91E08F75,HDE754447
Navy Combat~3FDCA8BFD9F800AE:0340C39B~F73102655.1E2F0834,L176F24A5.90351576,A63E05668.E5B8A1A9,T57D262D2.DD6CF7CC,H16BF1C70
Navy Combat 2~3FDCA8BFD9F800AE:EA5E0F7A~F73102655.1E2F0834,L176F24A5.90351576,A63E05668.E5B8A1A9,T57D262D2.DD6CF7CC,HB6350D22
Navy Off Duty~4A7B7AF98F05BE42:13B56228~F22509633,T886D398A.CF0F312F,L53BD1D44.90351576
Navy Dress Uniform~259E5332EA9FC78A:0CFED7DF~WE2CF7FD7,I82F40164,L5D9EC191,F0237B7B3,T8125553C.2B21D9EB
Coast Guard~7C1609848CA49D85:13B56228~W35DCE88C,F73102655.1E2F0834,LFFFCD0EA.90351576,H80A51391,O0147A05C.668EB5C3,T52968409.CF0F312F
Coast Guard Rain Coat~BE4BEFBBA7BE8A4D:3F4D392B~F73102655.1E2F0834,LFFFCD0EA.90351576,OE03A9F4B,TD3F1E307.19A78FBC,UBE0CA13F
Coast Guard Tactical~7836282484C64B0B:AB2E90FC~A63E05668.E5B8A1A9,LC2E15E70.90351576,T5F9E9E01.CF0F312F,H65D7F4DB,F73102655.1E2F0834
Elite Coast Guard~EE7356B24682FB94:5B7D71B7~F3CC4D963.1E2F0834,U7B3DC03D,L0DA2FAFB.89D84801,T52968409.CF0F312F,HD80B8D75
Elite Coast Guard, Light Armor~E4FC08F0EA154ED0:EA5E0F7A~F3CC4D963.1E2F0834,U7B3DC03D,L0DA2FAFB.89D84801,T52968409.CF0F312F,A63E05668.E5B8A1A9,HF356440A
Elite Coast Guard, Heavy Armor~9840711075AE2DD8:DC7E739B~A63E05668.D74F04D6,F3CC4D963.1E2F0834,U9BA03E4D.4C281F72,H524DB099,T89584CB8.DD6CF7CC,L0DA2FAFB.89D84801,MBC66EDF8.35570A4E,GD6E2DC8E.B84FC004
]],
        hood = [[
All Black~~TAB96D66C.A03CDD16,L239BE3CC,ME05B6C78,F54C3D591
Blue Paisley~~TD94CB09F.9ED83011,L74C337F0,MA7407459,H2166AB26,F5CBADFF1,N60DEC023
Red Flag~~TAFEC22C6,L7D064876,M74AA0F2D,H13800F59,F5CBADFF1,N7394658E
Green Rag~~TAA41DEF9,L0100FAEF,M82E3ABA0,H7D38E2CD,FFBD240F4,NBEAB6457
Corner Boss~~TDEA658C2,LFBC0227E,HC8C19DB6.1465A09B,F5CBADFF1,N7394658E,K554FE114,J3FC7A60F
Crash Out~~T00CF3D69,L61C03B50,MBD62256E,F54C3D591,N572082D2
Olive Camo~~TCC3F2187,LDACE9EAD,H70734E91,MFF542E8D,FFBD240F4
Baller~~T7DFEECF4,L4FDB59CF,H11642357,FFBD240F4,N7394658E,J3FC7A60F
Track Star~~O589E9CCE,T6E7F7BAE,LFE95E8C4,F5CBADFF1,NBEAB6457,HA0EE4A34
]],
        tactical = [[
SWAT, Heavy Armor~E30935864A8FDB5A:AB2E90FC~A63E05668.D74F04D6,U9BA03E4D.4C281F72,TE082C0EA.DD6CF7CC,L6A373DF9,M457BAAA0.35570A4E,F73102655,H524DB099.AC77EA31,GB83B6662.B84FC004
SWAT, Light Armor~F3DE794C9BFD8990:5B7D71B7~A63E05668.E5B8A1A9,U9BA03E4D,L6A373DF9.89D84801,F73102655,T7A4ADCFE.F8A80346,M457BAAA0
Tactical Unit, Heavy Armor~3E66882A045E8FC4:DC7E739B~U9BA03E4D,H6EB54563.758C7C5F,A20BD8EB6.E5B8A1A9,L1CD5A36C.0EC314C7,F4EFA7DCE,E3023C5CD.C8619955,T72B95480.82CCD8D0,GEDF32E94
Tactical Unit, Light Armor~47F2958A688E9B31:8CBF576E~W805FA312,F3CC4D963.1E2F0834,LCF130210,T3FB5641D.2B21D9EB,QD50A1A4F,GECA5E6A4,AC4132FDC
Tactical Unit 2, Heavy Armor~BAD2D44A1C5B52FB:AB2E90FC~L808C7CF4.89D84801,U9BA03E4D,T244DBD92.82CCD8D0,AC361C738.E5B8A1A9,F4EFA7DCE,HFAAFA4BA.673DDFC2,GD6E2DC8E.B84FC004
Airport Police Tactical~A18BA334EBDA2C28:AB2E90FC~T19C9CF6D.E1FC3200,LA265163A,F73102655.1E2F0834,A95ABBA1E
Beach Police~0BAF7D0D002F6FFE:D215AB9E~W0F8D0D80,H1415E671,L95ECF885,F4EFA7DCE,TCA66AB02.C312983A
Motorcycle Police~7B01DF1013D9F4D7:EA5E0F7A~G7714CE5E,QCA781B2A,HBA32983E,L914DA121.4C78838E,TC5242555.E1FC3200,F2563C682,U9BA03E4D
Agent~3BB4BB9607AE1C3F:CE8DD7BA~OFED108BC,F035BCB25.1E2F0834,GC3282671,L47E89AAF,TDF93C60E.88B2D58C,E3023C5CD.C8619955,WACF05763
Bodyguard~4C526F3BBA2D8444:3EBC3B59~TF37B9A46.CF0F312F,L2850AB26,FAB78D7DD.1E2F0834
Prison Guard~0E08D3B4E1D1BD35:AB2E90FC~W805FA312,F4EFA7DCE.1E2F0834,LB57E3C3D,T69D9F182.2B21D9EB,Q0D7CB202
]],
        gangs = [[
Guardia~3A978560BD62CDE3:5B4BF3B0~F0160EEF9,K8D09CA1D,I7498F614,N39C9CE86.B2A5860B,L7681F1BA,W6B9E37CE,T6E939895.D0E9DCBF,T529E1AAA.5C65B9F9
Guardia 2~3A978560BD62CDE3:49D4C452~T3F71D3A6.F656C40F,L0BC80C2C.0CA9532A,W0467327B,FE0A35A4C,N841BEE09.E80F70DE,IEA595B4B,KFE65ABC4,F0E170A34
Guardia Guard~47A40FB31D871395:5B7D71B7~W33771162,I50930625,L2F86678C,F2413B688.1E2F0834,K32E038D7,GF2DAFD34,TDC487758
Guardia Guard 2~47A40FB31D871395:AB2E90FC~NAFD953D3.B2A5860B,ICFEE70EA,K2DD956E1,FBE318338.1E2F0834,L06D294B7,W71CC6A18,T447E06AA.D0E9DCBF,T7FF48646.5C65B9F9
Guardia Boss~AD1E45F84BBCB6C0:EA5E0F7A~N8F0985E6,L25CF1839,FA39F00A3,T72ABA181.8E14AAC1,W33771162,HD407CAA7,O77DA8F8C
Cartel Gunman~052C28DD4E645BE0:DC7E739B~A7BE93D71,UCB6F3EFA,L1EFD4683,F67D2D61F,T473F075F.82CCD8D0
Cartel Gunman 2~052C28DD4E645BE0:C3CF4581~A8B1E35E0,TA981A06B.CF0F312F,F96DBEBA7,L46E1F64F
FAP Masked~DB2B16EA614DF668:13B56228~U90B6AE31.4C281F72,F09968ED3.1E2F0834,HAC214B0E.1465A09B,G2E31DEBB,Z5A4A0CB8,MDB90CF40
FAP~206AF37D527CB3E0:AB2E90FC~T54486270.05C36E72,L4EF3D018,FDD8CE20C.1E2F0834
Final Chapter Biker~F409F72CEE49EDE6:1C8169AC~T93FA408C.F656C40F,L33BC15D1,V04C394C8.4733C770,W9CFFCC14,F3E07AD07.1E2F0834,ND2551712,IDF90FCB8,K1381746F
Final Chapter Biker 2~F409F72CEE49EDE6:712110AE~L8433072D,VB78C7A5B,G22A609D8.EBFD59B5,WBD938320,FD71B09E9.1E2F0834,N9D6741EF.8DFE0644,I9C4C037E.5A020B0C,K90A8DB57,T5B2474AC
Final Chapter Boss~82CE64EDB982F29B:DC7E739B~N841BEE09.B2A5860B,F67D2D61F,V5B823180.4733C770,L33BC15D1,T5AA7B7A9.7374B376,H3C5CC138.1465A09B,GCD9BA012
Kingfishers~C6781EFA67D2DAE7:AB2E90FC~F78FF645A,KC8531E59,ZEE7BFFFA,H39F2AB3D
Kingfishers 2~C6781EFA67D2DAE7:2D7117FB~F78FF645A,LAA6268E4,HDDC4DEF1
M7 Mara~738D7DEA1347CCC9:BF7DBCEA~I094D8BAF,L7202E2CB,F3596887E,T9DCDC08C,MBC99D0AB,FEBC88B36,T2814496A
M7 Mara Masked~704825B738D59AD6:5B7D71B7~L7202E2CB,F2E0D462C,A5599FB5B,MF60E54E5,G759288A2,T6828E306.CF0F312F,U89174C8C
M7 Mara Masked 2~704825B738D59AD6:AB2E90FC~L279C29B0,FAC0859E8,TFDC56B76,A0A366B46,M4B4BC2A0
M7 Mara Boss~3A9068264B217056:DC7E739B~L8DD757FA,F9CF8208C,GA0808F7B,ND3E94610.C0F27B48
Polilla Negra~B71CA950F8EADFE5:8CBF576E~I50930625,K3B3B9482,F0F8BCB3A.F6C55685,L3C16E0E6,NAFD953D3.06AB1945,GB7BC6E73,T40F7A871.CEF342B1,WC12BA7D3
Polilla Negra 2~B71CA950F8EADFE5:3F4D392B~N5A5DABEC.413A058C,L95E7760D,FC37F9136.057FF3FA,O56D56C11,W721A599A,I9FFF4980,TC8108E63.CF0F312F
Polilla Negra Cowboy~99AAB817C549B47E:CE8DD7BA~IF772BC2C,TEF6422E3.2B21D9EB,K3B3B9482,FFF05490E.F6C55685,L850F43B7,WE38B7278,NAFD953D3.06AB1945,H42D4E165,OC0AFC8E0
Polilla Negra Boss~7905F33CCFC2E4E3:8CBF576E~LD7C50788,TA618EC33.D0E9DCBF,NF25D0639,WADFA5E09,K8D09CA1D,I436F3612,F2915FF86.F6C55685,TFA02D7A5.5C65B9F9,OFED108BC,GB984D559,H1B704735
San 4 San~BC50B64D025B33B9:30799ED4~KAA5069A9,W31D42910,N8CB0D05A,H2E1A4162,TDF3565CF,L9FBDA7BB,F03C8E143.1E2F0834
San 4 San 2~BC50B64D025B33B9:BF7DBCEA~FEF550011.1E2F0834,L8DB569C6,WA61B4F74,K3B3B9482,TBDD88FB3,N5A5DABEC
San 4 San Guard~B878414F80DF5B42:AB2E90FC~W71CC6A18,F69A1F977,K3B3B9482,LC967E00C,T2B9364E6
San 4 San Boss~AC15C475079DB8C2:5B7D71B7~F02345580,K3B3B9482,N8CB0D05A,L5AF89C9E,TC8BE0868,G7206D779
Cash City~724ABB11BF7F968F:13B56228~L7F3778D0,FB46FAFC5,K335E3B66,T877A85A9,N841BEE09.06AB1945,GD5C0F3F8
Cash City 2~724ABB11BF7F968F:DC7E739B~K048340D8,N3A92C24E,H72E8FEDE.1465A09B,L4E2C4F96,F1D96E62C,WF56FAD41,T1358BDFC,I6E642A0A,OE9E61086,G66FE105C
Italian Mafia~60EF4825CE79BDFE:3F4D392B~L526AEBB7,NF56A7197,FFA6A4D85,G06ABF18B,O1109B254,T9FF6A116.CEF342B1
Italian Mafia Muscle~B8728E14ED8561C8:3F4D392B~L9D18FCE9,FDB00F703,U3EB23070,TC588685C,A82C4094B
]],
    },
    {
        military = [[
Desert Patrol~~T12289416,L918AF9F1,F99700AAD,A4F08B5C2,HE1CD9FB3,MF6B914EB
Night Ops~~TE7694A4A,LE088AD64,F572496A3,AAA9DECEF,M44F79A15
Jungle Fighter~~O23509BD2,T7AF22C1B,L9D37F3EF,F572496A3,H09E213DE
Urban Camo~~T24F9B9B8,L2C620EFA,FE3231E16,M196F5A4F,HDF9C4D7C
Woodland Soldier~~TF9A7EEC7,L16480369,F572496A3,A39FC8BAA,M07F6B766,H73FD66AA
Tiger Stripe~~TE7694A4A,L17BB063B,FF4F941C2,AAA9DECEF,M0F9EAF68
Coast Guard~12CD96FF8452592A:F53AA857~F346B5CF5.1E2F0834,VE78973B1,L41173AB1,T4B813658.CF0F312F,HD529EE02,W701F2E9B.B8CCC339
]],
        hood = [[
All Black~~T2165E156,L0527B547,M44F79A15,FB02D5FF0
Blue Paisley~~T56D431CB,L0161CA1E,M73A8B7D0,F55631FA5,N50D7B98A
Pink Paisley~~TA8A35568,L7D8EEBA1,M5DF78C6E,F55631FA5,N058D22F6
Track Star~~O59700496,T56D431CB,L71B642C8,F55631FA5,N058D22F6,H6091BFD3
Baller~~T9BD64537,LAB51FB35,HE5F3BFCF,FB02D5FF0,N058D22F6,JE267091F
Denim Queen~~OCE38AC7F,T56D431CB,LCDAA0AAE,H6E425B34,FB02D5FF0,K6539DB49
Heat~~T3BE66317,L0862E299,MA726766F,FB02D5FF0
]],
        tactical = [[
Beach Police~104FC936332E200B:BF7DBCEA~FE5783F10.1E2F0834,LDB144211,TA69F9784.8B3A54BC,W554624A6
Motorcycle Police~EF6B3FFB9C2FC569:EA5E0F7A~GFEA19982,QB5CBFCC0,F20CD03A6,HE39700C6,L753EAACD.4C78838E,TE35313BF,UEE156D7E
]],
        gangs = [[
Guardia~D507B1E6ED90A635:3F4D392B~N4322F6F6,F0108D9C1,WB80B93E0,I883A2724,MCC73E688.11B9F9AB,L6FD40A92,T92FEC69F
Guardia 2~D507B1E6ED90A635:AA168298~T0F0C488F.4D27F6A9,L2333EF48,G9DBE4E37,WD68C6F69,F878ECB21,N122A99CB,IFFDE71A8,KAE592B24
Cash City~BD770653856867A6:EA5E0F7A~W42F96292,F5C2E0666,N766B8D30,I531A7496,K6EA53DF4,L5131828A,T2654DC0D.9ED83011
Cash City 2~BD770653856867A6:67FB0A96~KD8D79A41,GF8BBD44F,KB0A91A47,N504BF60F,T83A12AC3,L91677D2C,FC9C6133A
Final Chapter Biker~1FBF3726A9B86031:DC7E739B~FAE702A15.1E2F0834,T814F124C,K7639E866,H9F1B00D2,N6802B5B6,G50B58792,LC45A228E,W554624A6
Final Chapter Biker 2~1FBF3726A9B86031:0CFED7DF~T0505C0FB,L133FFA56.0CA9532A,O7205256F,M2304E66D,N553F2F8B,IA2222E93,K2F423DA8,KDEBD4487,F9495042B
Kingfishers~E04258F0C2377648:6709FC7C~T762E2A0B,L5EBC362F,H8CFD64F0,G7A795274,F4A1F495E.1E2F0834,IB53C2DBA
M7 Mara~E0C62E31266A361A:DC7E739B~NAF1EEA53,F6CDFFBA7,L6ECB88B0,TEE1C4726
M7 Mara 2~E0C62E31266A361A:5B7D71B7~KB1A41C76,F0CC13D3E,BB5442F8B,L26283CF2,MD0C33FAE
Polilla Negra~9739BBF778300C33:3F4D392B~LB2775947,FB36E492A,W97051CE5,TC1FDFEDD,K9E71D9B2
Polilla Negra 2~9739BBF778300C33:DC7E739B~ZF70BEE88,LD644113F,FAC62C368,N100AB57A,KBD8E044E
San 4 San~339426C6C267F239:6709FC7C~TC85F8189,LE6C064F9.0CA9532A,GB51378AE,W47696B52,FF16DA79E,N30B3D9CC,I1F03BCD0,KDC41F10B
San 4 San 2~339426C6C267F239:1B387452~LEEC9C4C2,TCAAE29FA.9ED83011,MA717F283.11B9F9AB,W8EC92145,F70B53B0D.1E2F0834,IFC59F98E,K6FBE5295
]],
    },
}
function Data.outfits(who, sub)
    local out = {}
    for line in string.gmatch(OUTFITS[who] ~= nil and OUTFITS[who][sub] or "", "[^\n]+") do
        local name, from, rest = string.match(line, "^([^~]*)~([^~]*)~(.*)$")
        out[#out + 1] = { name = name, from = from ~= "" and "0x" .. from or nil, wear = rest }
    end
    return out
end

-- What the people of the game wear goes into the same parts as the clothes of the shops.
for who, list in ipairs(More.PIECES) do
    for sub, text in pairs(list) do
        PIECES[who][sub] = (PIECES[who][sub] or "") .. text
    end
end

local color_names = nil
function Data.color(number)
    if color_names == nil then
        color_names = {}
        for name in string.gmatch(COLORS, "[^|]+") do
            color_names[#color_names + 1] = name
        end
    end
    if number > 0x800 then -- clothes of the game's people have no names for their colours
        return "Style " .. number - 0x800
    end
    return color_names[number] or ""
end

local function read_piece(line, sub)
    local name, layer, rest = string.match(line, "^([^~]*)~([^~]*)~(.*)$")
    local piece = { name = name, layer = layer, sub = sub, items = {} }
    for item, color in string.gmatch(rest, "(%x%x%x%x%x%x%x%x)(%x+)") do
        piece.items[#piece.items + 1] = { item = item, color = tonumber(color, 16) }
    end
    return piece
end

-- The pieces of one part of the shop: { { name, layer, sub, items = { { item, color } ... } } ... }
-- The same tables every time, so a picked colour is remembered.
local opened = { {}, {} }
local function by_name(a, b) -- "Jeans 2" before "Jeans 10"
    return a.sort < b.sort
end
function Data.pieces(who, sub)
    if opened[who][sub] == nil then
        local out = {}
        for line in string.gmatch(PIECES[who][sub] or "", "[^\n]+") do
            local piece = read_piece(line, sub)
            piece.sort = string.gsub(string.lower(piece.name), "%d+", function(n) return string.rep("0", 6 - #n) .. n end)
                .. string.format("~%04d", #out)
            out[#out + 1] = piece
        end
        if More.PIECES[who][sub] ~= nil then
            table.sort(out, by_name)
        end
        opened[who][sub] = out
    end
    return opened[who][sub]
end

-- How many pieces, without unpacking them.
function Data.count(who, sub)
    return select(2, string.gsub(PIECES[who][sub] or "", "\n", ""))
end

-- Whether its pieces were unpacked already.
function Data.is_open(who, sub)
    return opened[who][sub] ~= nil
end

function Data.has(who, sub)
    return PIECES[who][sub] ~= nil
end

-- Which piece an item is, and the number of its colour. nil when it is not in the shop.
local found = { {}, {} }
local function look_for(who, item)
    for sub, text in pairs(PIECES[who]) do
        local from = 1
        while true do
            local at = string.find(text, item, from, true)
            if at == nil then
                break
            end
            local before = string.sub(text, at - 1, at - 1)
            if before == "~" or before == "," then
                -- Only its own line is unpacked.
                local first = at
                while first > 1 and string.byte(text, first - 1) ~= 10 do
                    first = first - 1
                end
                local piece = read_piece(string.match(text, "^[^\n]*", first), sub)
                for i, entry in ipairs(piece.items) do
                    if entry.item == item then
                        return piece, i
                    end
                end
            end
            from = at + 1
        end
    end
    return nil
end

function Data.find(who, item)
    local known = found[who][item]
    if known == nil then
        local piece, at = look_for(who, item)
        known = { piece, at }
        found[who][item] = known
    end
    return known[1], known[2]
end

-- The models whose people wear a piece, or nil when the shops have it: { "0x...", "0x..." }
local lenders = nil
function Data.lenders(item)
    if lenders == nil then
        lenders = {}
        for name, first, second in string.gmatch(Lend.PINS, "(%x%x%x%x%x%x%x%x)(%x%x%x)(%x%x%x)") do
            lenders[name] = first .. second
        end
    end
    local pair = lenders[item]
    if pair == nil then
        return nil
    end
    local out = {}
    for number in string.gmatch(pair, "%x%x%x") do
        local at = tonumber(number, 16) * 16
        if number ~= "FFF" then
            out[#out + 1] = "0x" .. string.sub(Lend.MODELS, at + 1, at + 16)
        end
    end
    return out
end

-- Pieces with all these words in their name or the names of their colours.
function Data.search(who, words, most)
    local out, wanted = {}, {}
    for word in string.gmatch(string.lower(words), "%S+") do
        wanted[#wanted + 1] = word
    end
    for _, group in ipairs(Data.GROUPS) do
        for _, sub in ipairs(group.subs) do
            for _, piece in ipairs(Data.pieces(who, sub.id)) do
                local name, all, color_at = string.lower(piece.name) .. " " .. string.lower(sub.name), true, nil
                for _, word in ipairs(wanted) do
                    if string.find(name, word, 1, true) == nil then
                        local found = false
                        for i, entry in ipairs(piece.items) do
                            if string.find(string.lower(Data.color(entry.color)), word, 1, true) then
                                found, color_at = true, color_at or i
                                break
                            end
                        end
                        all = all and found
                    end
                end
                if all then
                    out[#out + 1] = { piece = piece, sub = sub, at = color_at }
                    if #out >= most then
                        return out
                    end
                end
            end
        end
    end
    return out
end

-- How a piece can be worn, the usual way first.
local look_of = nil
function Data.looks(item)
    if look_of == nil then
        look_of = {}
        for name, set in string.gmatch(Data.LOOKS, "(%x%x%x%x%x%x%x%x)(%d+)") do
            look_of[name] = tonumber(set)
        end
        local before = #Data.LOOK_SETS
        for i, set in ipairs(Lend.LOOK_SETS) do
            Data.LOOK_SETS[before + i] = set
        end
        for name, set in string.gmatch(Lend.LOOKS, "(%x%x%x%x%x%x%x%x)(%d+)") do
            look_of[name] = before + tonumber(set)
        end
    end
    local set = Data.LOOK_SETS[look_of[item] or 0]
    if type(set) == "string" then
        local list = {}
        for look in string.gmatch(set, "%x+") do
            list[#list + 1] = look
        end
        Data.LOOK_SETS[look_of[item]] = list
        set = list
    end
    return set
end

return Data
