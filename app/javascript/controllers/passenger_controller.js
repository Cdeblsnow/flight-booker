import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="passenger"
export default class extends Controller {
  static targets = ["passengerTemplate", "output"];
  static classes = ["visible"]

  connect() {
    console.log("Controller connected. Template target:", this.passengerTemplateTarget);
    this.previousNumPassengers = 0;
  }

  addOne(event){
    // handle add a unique id for each passenger completed
    //handle increase the number of passengers
    //hanlde togle to show remove button but dissable when number of passenger =1 
    event.preventDefault();
    let templateContent = this.passengerTemplateTarget.innerHTML;
    const unique = new Date().getTime();
    templateContent = templateContent.replace(/uniq_id/g,unique)

    this.outputTarget.insertAdjacentHTML("beforeend", templateContent)

  }

}


