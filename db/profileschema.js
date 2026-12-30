import mongoose from '../connect.js';

const profileSchema = mongoose.Schema({
        restaurantName:{
            type:String,
            required:[true,'Restaurant Name is required'],
        },
         phone:{
            type:String,
            required:[true,'Phone is required'],
            unique:true
        },
        address:{
            type:String,
            required:[true,'Address is required']
        },
         gstNumber:{
            type:String,
            unique:true
        },
         taxPercent:{
            type:String,
        },

},{
    timestamps:true
});

const Profile = mongoose.model('profile',profileSchema);

export default Profile;