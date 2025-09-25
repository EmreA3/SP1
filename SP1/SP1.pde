// Gruppetitler (A–D)
String[] groupTitles = { "GROUP A", "GROUP B", "GROUP C", "GROUP D" };

// Hold i hver gruppe (navnene skal matche filnavne i data/SP1-Flag/)
String[][] teamNames = {
  {"Russia", "Saudiarabia", "Egypt", "Uruguay"},
  {"Portugal", "Spain", "Morocco", "Iran"},
  {"France", "Australia", "Peru", "Denmark"},
  {"Argentina", "Iceland", "Croatia", "Nigeria"}
};

// Flag billeder for hvert hold 
PImage[][] teamFlags;

// en panel pr. gruppe
GroupPanel[] groupPanels;

void setup() {
  size(1000, 500);                         // vinduesstørrelse
  textFont(createFont("Arial", 20));       // standard font 

  // Indlæser alle flag
  // vi går igennem alle grupper og alle hold og loader et billede pr. hold
  teamFlags = new PImage[4][4];
  for (int groupIndex = 0; groupIndex < 4; groupIndex++) {
    for (int teamIndex = 0; teamIndex < 4; teamIndex++) {
      String path = "SP1/" + teamNames[groupIndex][teamIndex] + ".png";
      teamFlags[groupIndex][teamIndex] = loadImage(path);
    }
  }

  // Opretter 4 grupperpaneler en til hver
  // vi gemmer titel, holdnavne, flag og gruppens nummer til farvevalg
  groupPanels = new GroupPanel[4];
  for (int i = 0; i < 4; i++) {
    groupPanels[i] = new GroupPanel(groupTitles[i], teamNames[i], teamFlags[i], i);
  }
}

void draw() {
  background(20, 40, 70); // mørk blå baggrund

  // Deler vinduet i 2 kolonner × 2 rækker
  // simple tal for at holde koden let at læse
  int columnWidth  = width / 2;
  int rowHeight    = height / 2;
  int outerPadding = 12; // lidt luft i kanten

  // Tegner de fire gruppe paneler i hver deres felt 
  // Samme størrelse felter, hvert panel tegner selv titel, rækker, striber osv.
  groupPanels[0].drawPanel(0 + outerPadding, 0 + outerPadding, columnWidth - outerPadding * 2, rowHeight - outerPadding * 2); // øverst venstre
  groupPanels[1].drawPanel(columnWidth + outerPadding,0 + outerPadding, columnWidth - outerPadding * 2, rowHeight - outerPadding * 2); // øverst højre
  groupPanels[2].drawPanel(0 + outerPadding, rowHeight + outerPadding, columnWidth - outerPadding * 2, rowHeight - outerPadding * 2); // nederst venstre
  groupPanels[3].drawPanel(columnWidth + outerPadding, rowHeight + outerPadding, columnWidth - outerPadding * 2, rowHeight - outerPadding * 2); // nederst højre

  // Hvide skillelinjer
  stroke(255);
  strokeWeight(5);

  // Lodret linje i midten
  line(columnWidth, 0, columnWidth, height);
}
