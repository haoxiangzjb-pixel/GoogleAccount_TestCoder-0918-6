// JavaScript object with methods to get and set name
const nameObject = {
  _name: '', // private property to store the name

  // Method to get the name
  getName: function() {
    return this._name;
  },

  // Method to set the name
  setName: function(name) {
    this._name = name;
  }
};

// Export the object for use in other files
module.exports = nameObject;