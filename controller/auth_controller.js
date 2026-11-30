import User from '../db/authSchema.js';
import jwt from 'jsonwebtoken';
import bycrpt from 'bcrypt';



const options = {
     httpOnly: true,
  secure: true,      
  sameSite: 'none',
  maxAge: 24 * 60 * 60 * 1000,
}

const checkVerifyToken = async(req,res) => {
    res.status(200).json({success:true,message:'accessToken is valid'})
}


const registerUser = async(req,res) => {
    try{

        const { userName , password } = req.body;

        console.log(userName , password )

        if([userName,password].some((i) => i?.trim() === '')){
           throw res.status(401).json({message:'plz fill the required feilds'})
        }

       const isExist = await User.findOne({userName})

       if(isExist){
          throw res.status(409).json({message:'userName allready exists'});
       }

       const user =  await User.create({
            userName, 
            password
       })

       const createUser = await User.findById(user._id).select('-password');

       if(!createUser){
          return res.status(500).json({message:'some thing went worng'});
       }

       return res.status(201).json({
        message:'user successfully created',
        data:createUser,
    });

    }catch (e){
        return res.status(500).json({'message':`${e.message}`})
    }
}

const loginUser = async(req,res) => {
    try{

        const { userName , password } = req.body;
        console.log(password)
        if (!userName?.trim() || !password?.trim()) {
        return res.status(400).json({
            message: "Please fill all required fields"
        });
}

        const user = await User.findOne({userName})

        if(!user){
             return res.status(401).json({message:'User Name invalid'})
        }   

        const isPosswordCorrect = await user.isPasswordCorrect(password);

        if(!isPosswordCorrect){
            return res.status(401).json({message:'userName and password is invalid'})
        }

        const { accessToken , refreshToken } = await genrateAccessTokenRefreshToken(user._id);

        const loginUser = await User.findById(user._id).select('-password');

        return res.cookie("accessToken",accessToken,options)
        .cookie("refreshToken",refreshToken,options)
        .status(201).json({
            success:true,
            message:'Login success',
            user:loginUser,
            accessToken,
            refreshToken
        })

    }catch (e){
         if (res.headersSent) {
                return;
         }
        return res.status(500).json({ success: false,message:'Internal Server error'})
    }
}


const resetPassword = async (req, res) => {
  try {
    const { userName, password, confirmPassword } = req.body;
 
    if (!userName?.trim() || !password?.trim() || !confirmPassword?.trim()) {
      return res.status(400).json({ message: 'All fields are required' });
    }

    if (password.length < 6) {
      return res
        .status(400)
        .json({ message: 'Password must be at least 6 characters' });
    }

    if (password !== confirmPassword) {
      return res.status(400).json({ message: 'Passwords do not match' });
    }

    const user = await User.findOne({ userName: userName.trim() });

    if (!user) {
      return res.status(404).json({ message: 'User not found' });
    }

    // Hash here. Remove this line if your User model already hashes in a pre('save') hook.
    user.password = password;
    await user.save();

    return res.status(200).json({
      success: true,
      message: 'Password updated successfully',
    });
  } catch (e) {
    console.error('resetPassword error:', e);
    return res.status(500).json({ message: 'Internal server error' });
  }
};

async function genrateAccessTokenRefreshToken(id){
    try{
        const user = await User.findById(id);
        const refreshToken = await user.genrateRefreshToken();
        const accessToken = await user.genrateAccessToken();
        user.refreshToken = refreshToken;
        user.save({validateBeforeSave:false});
        return {accessToken , refreshToken}

    }catch (e){
       console.log(`error in genrateAccTokenRefrTon ${e.message}`)
    }
}

const logout = async(req,res) =>{
    try{
        const id = req.user.id;
        if(!id){
          return res.status(404).json({message:'id not found'})
        }

        await User.findByIdAndUpdate(id,
            {
                $set:{refreshToken:null}
            },{
                new:true
            }
        )
        
        return res
        .clearCookie('accessToken',options)
        .clearCookie('refreshToken',options)
        .status(201)
        .json({
            logOut:true,
            message:'Logout successfully'
        })
    }catch (e) {
        console.log(`error in logot ${e.message}`)
    }
}

const getRefreshAccessToken = async(req,res) => {
    try{

        const token = req.cookies.refreshToken || req.body.refreshToken;

        console.log(`req.cookies.refreshToken = ${req.cookies.refreshToken}`)

        if(!token){
            return res.status(404).json({message:'token not found'})
        }

        const decodedToken = jwt.verify(token,process.env.REFRESH_TOKEN_SECRET);

        const user = await User.findById(decodedToken.id);
         console.log(`user == ${user}`)
    
        if(!user){
            return res.status(401).json({message:'invalid refresh Token'})
        }
      
        if(token !== user?.refreshToken){
            return res.status(404).json({message:'token is expired or used'})
        }

       const { accessToken , refreshToken } = await genrateAccessTokenRefreshToken(user.id);

       return res.cookie('accessToken',accessToken,options)
       .cookie('refreshToken',refreshToken,options)
       .status(201)
       .json({
        message:'Access Token is Refresh',
        accessToken:accessToken,
        refreshToken:refreshToken
      })

    }catch (e){
        console.log(`error in getRefreshAccessToken ${e.message} `)
    }
}


export default  { registerUser , loginUser , checkVerifyToken, logout , resetPassword ,  getRefreshAccessToken };    