import Category from '../db/categorySchema.js';
import uploadCloudinery from '../utility/cloudnery.js';
import mongoose from 'mongoose';

const addCategory = async(req,res) => {
    try{
        console.log('is called')
        console.log(req.body.categoryName)

        const { categoryName } = req.body;


        if(!categoryName){
            return res.status(401).json({message:'required category Name'})
        }

        const image = req.files?.categoryImage[0].path;

        if(!image){
            return res.status(404).json({
                success:false,
                message:'Image not found'});
        }

        const categoryImage = await uploadCloudinery(image);

          if(!categoryImage?.url){
            return res.status(500).json({
                success:false,
                message:'Image upload failed'});
        }

        const category = await Category.create({
            categoryName,
            categoryImage:categoryImage.url ?? '',
            userId: req.user._id
        });

        return res.status(201).json({
            message:'category name add successfully',
            data:category
        })

    }catch (e){

        if (e.code === 11000) {
            return res.status(409).json({
                success: false,
                message: "Category already exists"
            });
        }
        console.log(`add category error ${e.message}`)
       return res.status(404).json({message:`${e.message}`})
    }
}

const getAllCategory = async(req,res) => {
    try{
        console.log(req.user._id);
        const getAllCategores = await Category.find({userId:req.user._id});
        return res.status(200).json({data:getAllCategores});

    }catch (e){
        console.log(`error in getAllcategory ${e.message}`)
        res.status(404).json({message:`${e.message}`})
    }
}

export const updateCategory = async (req, res) => {
    try {
        const id = req.params.id?.trim();
        const categoryName = req.body.categoryName?.trim();

        if (!mongoose.Types.ObjectId.isValid(id)) {
            return res.status(400).json({ success: false, message: 'Invalid category id' });
        }

        const category = await Category.findById(id);

        if (!category) {
            return res.status(404).json({ success: false, message: 'Category not found' });
        }

        const updates = {};

        // name: only change it when one is sent
        if (categoryName) updates.categoryName = categoryName;

        // image: works with upload.fields([{ name: 'categoryImage' }]) and upload.single('categoryImage')
        const newImage = req.files?.categoryImage?.[0]?.path || req.file?.path;

        if (newImage) {
            const cloudinaryImage = await uploadCloudinery(newImage);

            if (!cloudinaryImage?.secure_url) {
                return res.status(500).json({ success: false, message: 'Image upload failed' });
            }
            updates.categoryImage = cloudinaryImage.secure_url;
        }

        if (Object.keys(updates).length === 0) {
            return res.status(400).json({ success: false, message: 'Nothing to update' });
        }

        const updated = await Category.findByIdAndUpdate(
            id,
            { $set: updates },
            { returnDocument: 'after', runValidators: true }
        );

        return res.status(200).json({
            success: true,
            message: 'Category updated successfully',
            data: {
                _id: updated._id,
                categoryName: updated.categoryName,
                categoryImage: updated.categoryImage,
            },
        });
    } catch (e) {
        if (e.code === 11000) {
            return res.status(409).json({ success: false, message: 'Category already exists' });
        }
        console.error('updateCategory error:', e);
        return res.status(500).json({ success: false, message: 'Internal server error' });
    }
};

const deleteCategory = async(req,res) => {
    try{
        const { id } = req.params;
        console.log(id);
        const deleteCategory = await Category.findByIdAndDelete(id);

        return res.status(200).json({
            success:false,
            message:'category delete successfully',
            data:deleteCategory
        })
    }catch (e){
        return res.status(500).json({success:false,message:'Internal server error'})
    }
}

export default {addCategory , getAllCategory , updateCategory , deleteCategory};





