import { v2 as cloudinary} from 'cloudinary';
import fs from 'fs';
import dotenv from 'dotenv';
dotenv.config();

cloudinary.config({
  cloud_name: process.env.CLOUD_NAME,
  api_key:process.env.API_KEY,
  api_secret:process.env.API_SECRET
});

const uploadCloudinery = async(localfilePath) => {
    try{
            if(!localfilePath) return null;

            const res = await cloudinary.uploader.upload(localfilePath,{
                resource_type:"auto"
            })
            return res;
    }catch (e){
            console.error('cloudinary error:', e.message);
            return null;
    }finally{
            if(localfilePath){
                fs.promises.unlink(localfilePath).catch(() => {});
            }
    }
}

export default uploadCloudinery;