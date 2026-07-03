terraform {
  cloud {
    organization = "YOUR_TFC_ORG"

    workspaces {
      name = "fifaapp-eks"
    }
  }
}
