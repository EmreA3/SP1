 
 // Denne klasse tegner én gruppe (titel + 4 rækker)
// Hver række har: hvid boks, flag til venstre, navn i midten, farvet firkant til højre.

class GroupPanel {
  String titleText;      // fx "GROUP A"
  String[] countryNames; // 4 landenavne
  PImage[] countryFlags; // 4 flag-billeder
  int panelIndex;        //  bruges til at vælge farve 

  // Constructor: gemmer værdierne
  GroupPanel(String titleText, String[] countryNames, PImage[] countryFlags, int panelIndex) {
    this.titleText    = titleText;
    this.countryNames = countryNames;
    this.countryFlags = countryFlags;
    this.panelIndex   = panelIndex;
  }

  // Tegner hele panelet i det rektangel vi får (x, y, width, height)
  void drawPanel(int startX, int startY, int panelWidth, int panelHeight) {
    
    // indstillinger (kan ændres uden at vi behøver at ændre hele koden)
    int titleY        = startY + 20;           // hvor gruppetitlen skrives
    int topSpacing    = 30;                    // luft over første række
    int rightStripeW  = 12;                    // bredde på farvet firkant i højre side
    int numberOfRows  = countryNames.length;   // burde være 4
    int rowSpacing    = 4;                     // luft mellem rækker
    int rowSlotHeight = (panelHeight - topSpacing) / numberOfRows;  // farve til hver række
    int rowBoxHeight  = rowSlotHeight - rowSpacing;                 // selve hvide boks
    int flagWidth     = int(rowSlotHeight*1.8);                   // flag lidt bredere end højden
    int rightStripeX  = startX + panelWidth - rightStripeW;         // x for højre farve box

    // Vælg farve pr. panel: hvis gruppen er 0 eller 2 = blå, ellers gul
    int accentColor;
    if (panelIndex == 0 || panelIndex == 2) {
    accentColor = color(0, 200, 255);   // blå
    } else {
      accentColor = color(255, 220, 0);   // gul
    }

    // Titel 
    fill(accentColor);
    textAlign(CENTER, CENTER);
    textSize(24); 
    text(titleText, startX + panelWidth / 2, titleY);

    // Tegner alle rækker (4 stk)
    for (int i = 0; i < numberOfRows; i++) {
      int rowY = startY + topSpacing + i * rowSlotHeight + 5; // +5 for lidt ekstra luft mellem

      // Hvid baggrund for rækken
        fill(255);
        noStroke();                   // ingen sort kant
        rect(startX, rowY, panelWidth, rowBoxHeight);

      // Flag i venstre side
      PImage img = countryFlags[i];
      if (img != null) {
        imageMode(CORNER);
        image(img, startX, rowY, flagWidth, rowBoxHeight);
      }

      // Landets navn ved siden af flaget
      fill(0);
      textAlign(LEFT, CENTER);
      textSize(25);
      text(countryNames[i].toUpperCase(), startX + flagWidth + 10, rowY + rowBoxHeight / 2);

      // Farvet firkant helt ude til højre
      noStroke();
      fill(accentColor);
      rect(rightStripeX, rowY, rightStripeW, rowBoxHeight);
    }
  }
}
