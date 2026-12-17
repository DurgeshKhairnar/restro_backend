import { v2 as cloudinary} from 'cloudinary';
import fs from 'fs';

cloudinary.config({
  cloud_name: 'dy0i5ndo3',
  api_key:'486158976726245',
  api_secret:'JOmhYpg21KOj8ynyQRGNN64uGA8'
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