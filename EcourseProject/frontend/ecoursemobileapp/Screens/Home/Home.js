import { Text, View } from "react-native";
import Styles from "../../Styles/Styles";
import { useEffect, useState } from "react";
import Apis, { endpoint } from "../../Configs/Apis";


const Home = () => {
    const [categories, setCategories]=useState([]);
    const [course, setCourse]=useState([]);
    const [loading, setLoading]=useState(false)
    
    const loadCategories=async() => {
        let res =await Apis.get(endpoint['categories']);
        setCategories(res.data)
    }

    useEffect(()=>{
        loadCategories();
    }, []);
    return(
        <View style={Styles.container}>
            <View>
                {categories.map(c => <Chip></Chip>)}
            </View>
        </View>
    )
}

export default Home;