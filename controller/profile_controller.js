import Profile from '../db/profileschema.js';


export const addProfileInfo = async(req,res) =>{
   try{
         const {restaurantName,phone,address,gstNumber,taxPercent} = req.body;

    if([restaurantName,phone,address,gstNumber,taxPercent].some((i) => i.trim() === '')){
        return res.status(404).json({'success':false,'message':'all field are required'});
    }

    const isExists = await Profile.findOne({restaurantName});

    if(isExists){
         return res.status(409).json({'success':false,'message':'this restaurant all ready exists'});
    }

    const profile = await Profile.create({
        userId:req.userId,
        restaurantName,
        phone,
        address,
        gstNumber,
        taxPercent
    });

    res.status(201).json({"success":true,'message':'Profile created Successfully',data:profile});
   }catch (e){
        res.status(500).json({'success':false,'message':'Internal server error'})
   }
} 