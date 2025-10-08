function displayCurrentTime() {
    var curtime = new Date();
    var curhour = curtime.getHours();
    var curmin = curtime.getMinutes();
    var cursec = curtime.getSeconds();
    var time = "";

    var myDays = ["Chủ nhật", "Thứ hai", "Thứ ba", "Thứ tư", "Thứ năm", "Thứ sáu", "Thứ bảy", "Chủ nhật"]

    var _day = curtime.getDate(), _month = curtime.getMonth() + 1, _year = curtime.getFullYear();

    if (curhour == 0) curhour = 12;
    var typeTime = (curhour > 12 ? "CH" : "SA");
    if (curhour > 12) curhour = curhour - 12;

    time =
        myDays[curtime.getDay()] + ", ngày " +
        (_day < 10 ? "0" : "") + _day + "/" +
        (_month < 10 ? "0" : "") + _month + "/" +
        _year + ", " +
        (curhour < 10 ? "0" : "") + curhour + ":" +
        (curmin < 10 ? "0" : "") + curmin + ":" +
        (cursec < 10 ? "0" : "") + cursec + " " +
        typeTime;
         
    document.getElementById("clock").innerHTML = time;
}