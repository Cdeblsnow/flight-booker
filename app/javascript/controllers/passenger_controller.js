import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="passenger"
export default class extends Controller {
  static targets = ["passengerTemplate", "output", "btn", "passengerCount"];
  static values = {passengerNumber: Number}
  static classes = ["visible"]

  connect() {
    console.log("Controller connected. Template target:", this.passengerTemplateTarget);
    this.passengerNumberValue = parseInt(this.passengerCountTarget.value) || 0
  }

  passengerNumberValueChanged(){
    if (this.hasPassengerCountTarget){
      this.passengerCountTarget.value = this.passengerNumberValue
    }

    if (this.hasBtnTarget) {
      const hide = this.passengerNumberValue <= 1
      this.btnTarget.classList.toggle(this.visibleClass, hide)
    }
  }

  addOne(event){
    //data: { passenger_target: "passengerCount"}%> handles stimulus from rails side
    this.passengerNumberValue++
    event.preventDefault();
    let templateContent = this.passengerTemplateTarget.innerHTML;
    const unique = new Date().getTime();
    templateContent = templateContent.replace(/uniq_id/g,unique)

    this.outputTarget.insertAdjacentHTML("beforeend", templateContent)

  }

  

  rmvOne(event){
    event.preventDefault()
    event.target.closest(".passenger-row").remove()
    this.passengerNumberValue--
    
  }

}


