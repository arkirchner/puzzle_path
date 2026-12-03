import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["area", "board", "placement", "result", "shape"]

  connect() {
    this.drawPlacements()
  }

  grab(event) {
    if (event.button !== 0 || this.drag || this.checking) return

    const shape = event.currentTarget
    shape.setPointerCapture(event.pointerId)
    this.drag = { shape, pointerId: event.pointerId }
  }

  move(event) {
    if (this.drag?.pointerId !== event.pointerId) return

    const { x, y } = this.boardPoint(event)
    this.position(this.drag.shape, x, y)
  }

  drop(event) {
    if (this.drag?.pointerId !== event.pointerId) return

    const { x, y } = this.boardPoint(event)
    const area = this.areaTargets.find((element) => {
      const bounds = element.getBBox()
      return x >= bounds.x && x <= bounds.x + bounds.width &&
        y >= bounds.y && y <= bounds.y + bounds.height
    })
    const placement = this.placementTargets[this.drag.shape.dataset.number - 1]
    this.drag = null
    placement.value = area?.dataset.number || ""
    this.place()
  }

  cancel(event) {
    if (this.drag?.pointerId !== event.pointerId) return

    this.drag = null
    this.drawPlacements()
  }

  place() {
    this.resultTarget.replaceChildren()
    this.drawPlacements()
  }

  startCheck() {
    this.checking = true
    this.drag = null
    this.drawPlacements()
    this.placementTargets.forEach((placement) => { placement.disabled = true })
  }

  endCheck() {
    this.checking = false
    this.placementTargets.forEach((placement) => { placement.disabled = false })
  }

  drawPlacements() {
    const occupied = new Map()
    this.shapeTargets.forEach((shape, index) => {
      const area = this.areaTargets[this.placementTargets[index].value - 1]
      if (!area) {
        this.position(shape, shape.dataset.homeX, shape.dataset.homeY)
        return
      }

      const slot = occupied.get(area) || 0
      const x = area.x.baseVal.value + 50 + (slot % 3) * 40
      const y = area.y.baseVal.value + 44 + Math.floor(slot / 3) * 38
      this.position(shape, x, y)
      occupied.set(area, slot + 1)
    })
  }

  boardPoint(event) {
    return new DOMPoint(event.clientX, event.clientY).matrixTransform(this.boardTarget.getScreenCTM().inverse())
  }

  position(shape, x, y) {
    shape.setAttribute("transform", `translate(${x} ${y})`)
  }
}
