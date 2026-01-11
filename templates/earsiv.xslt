<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:cac="urn:oasis:names:specification:ubl:schema:xsd:CommonAggregateComponents-2" xmlns:cbc="urn:oasis:names:specification:ubl:schema:xsd:CommonBasicComponents-2" xmlns:ccts="urn:un:unece:uncefact:documentation:2" xmlns:clm54217="urn:un:unece:uncefact:codelist:specification:54217:2001" xmlns:clm5639="urn:un:unece:uncefact:codelist:specification:5639:1988" xmlns:clm66411="urn:un:unece:uncefact:codelist:specification:66411:2001" xmlns:clmIANAMIMEMediaType="urn:un:unece:uncefact:codelist:specification:IANAMIMEMediaType:2003" xmlns:fn="http://www.w3.org/2005/xpath-functions" xmlns:link="http://www.xbrl.org/2003/linkbase" xmlns:n1="urn:oasis:names:specification:ubl:schema:xsd:Invoice-2" xmlns:qdt="urn:oasis:names:specification:ubl:schema:xsd:QualifiedDatatypes-2" xmlns:udt="urn:un:unece:uncefact:data:specification:UnqualifiedDataTypesSchemaModule:2" xmlns:xbrldi="http://xbrl.org/2006/xbrldi" xmlns:xbrli="http://www.xbrl.org/2003/instance" xmlns:xdt="http://www.w3.org/2005/xpath-datatypes" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" exclude-result-prefixes="cac cbc ccts clm54217 clm5639 clm66411 clmIANAMIMEMediaType fn link n1 qdt udt xbrldi xbrli xdt xlink xs xsd xsi" xmlns:msxsl="urn:schemas-microsoft-com:xslt">
  <xsl:decimal-format name="european" decimal-separator="," grouping-separator="." NaN=""/>
  <xsl:output version="4.0" method="html" indent="no" encoding="UTF-8" doctype-public="-//W3C//DTD HTML 4.01 Transitional//EN" doctype-system="http://www.w3.org/TR/html4/loose.dtd"/>
  <xsl:param name="SV_OutputFormat" select="'HTML'"/>
  <xsl:variable name="XML" select="/"/>
  <xsl:variable name="linePerPage" select="12200"></xsl:variable>
  <xsl:variable name="legalMonetary">
    <xsl:choose>
      <xsl:when test="n1:Invoice/cac:LegalMonetaryTotal/cbc:AllowanceTotalAmount!=''">
        <xsl:value-of select="n1:Invoice/cac:LegalMonetaryTotal/cbc:AllowanceTotalAmount"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="number(0)"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:variable>
  <xsl:variable name ="linediscount" select="sum(n1:Invoice/cac:InvoiceLine/cac:AllowanceCharge/cbc:Amount)"></xsl:variable>
  <xsl:variable name="control">
    <xsl:choose>
      <xsl:when test="n1:Invoice/cbc:ProfileID='IHRACAT'">1</xsl:when>
      <xsl:otherwise>0</xsl:otherwise>
    </xsl:choose>
  </xsl:variable>
  <xsl:template match="/">
    <html>
      <head>	<script type="text/javascript">
					<![CDATA[var QRCode;!function(){function a(a){this.mode=c.MODE_8BIT_BYTE,this.data=a,this.parsedData=[];for(var b=[],d=0,e=this.data.length;e>d;d++){var f=this.data.charCodeAt(d);f>65536?(b[0]=240|(1835008&f)>>>18,b[1]=128|(258048&f)>>>12,b[2]=128|(4032&f)>>>6,b[3]=128|63&f):f>2048?(b[0]=224|(61440&f)>>>12,b[1]=128|(4032&f)>>>6,b[2]=128|63&f):f>128?(b[0]=192|(1984&f)>>>6,b[1]=128|63&f):b[0]=f,this.parsedData=this.parsedData.concat(b)}this.parsedData.length!=this.data.length&&(this.parsedData.unshift(191),this.parsedData.unshift(187),this.parsedData.unshift(239))}function b(a,b){this.typeNumber=a,this.errorCorrectLevel=b,this.modules=null,this.moduleCount=0,this.dataCache=null,this.dataList=[]}function i(a,b){if(void 0==a.length)throw new Error(a.length+"/"+b);for(var c=0;c<a.length&&0==a[c];)c++;this.num=new Array(a.length-c+b);for(var d=0;d<a.length-c;d++)this.num[d]=a[d+c]}function j(a,b){this.totalCount=a,this.dataCount=b}function k(){this.buffer=[],this.length=0}function m(){return"undefined"!=typeof CanvasRenderingContext2D}function n(){var a=!1,b=navigator.userAgent;return/android/i.test(b)&&(a=!0,aMat=b.toString().match(/android ([0-9]\.[0-9])/i),aMat&&aMat[1]&&(a=parseFloat(aMat[1]))),a}function r(a,b){for(var c=1,e=s(a),f=0,g=l.length;g>=f;f++){var h=0;switch(b){case d.L:h=l[f][0];break;case d.M:h=l[f][1];break;case d.Q:h=l[f][2];break;case d.H:h=l[f][3]}if(h>=e)break;c++}if(c>l.length)throw new Error("Too long data");return c}function s(a){var b=encodeURI(a).toString().replace(/\%[0-9a-fA-F]{2}/g,"a");return b.length+(b.length!=a?3:0)}a.prototype={getLength:function(){return this.parsedData.length},write:function(a){for(var b=0,c=this.parsedData.length;c>b;b++)a.put(this.parsedData[b],8)}},b.prototype={addData:function(b){var c=new a(b);this.dataList.push(c),this.dataCache=null},isDark:function(a,b){if(0>a||this.moduleCount<=a||0>b||this.moduleCount<=b)throw new Error(a+","+b);return this.modules[a][b]},getModuleCount:function(){return this.moduleCount},make:function(){this.makeImpl(!1,this.getBestMaskPattern())},makeImpl:function(a,c){this.moduleCount=4*this.typeNumber+17,this.modules=new Array(this.moduleCount);for(var d=0;d<this.moduleCount;d++){this.modules[d]=new Array(this.moduleCount);for(var e=0;e<this.moduleCount;e++)this.modules[d][e]=null}this.setupPositionProbePattern(0,0),this.setupPositionProbePattern(this.moduleCount-7,0),this.setupPositionProbePattern(0,this.moduleCount-7),this.setupPositionAdjustPattern(),this.setupTimingPattern(),this.setupTypeInfo(a,c),this.typeNumber>=7&&this.setupTypeNumber(a),null==this.dataCache&&(this.dataCache=b.createData(this.typeNumber,this.errorCorrectLevel,this.dataList)),this.mapData(this.dataCache,c)},setupPositionProbePattern:function(a,b){for(var c=-1;7>=c;c++)if(!(-1>=a+c||this.moduleCount<=a+c))for(var d=-1;7>=d;d++)-1>=b+d||this.moduleCount<=b+d||(this.modules[a+c][b+d]=c>=0&&6>=c&&(0==d||6==d)||d>=0&&6>=d&&(0==c||6==c)||c>=2&&4>=c&&d>=2&&4>=d?!0:!1)},getBestMaskPattern:function(){for(var a=0,b=0,c=0;8>c;c++){this.makeImpl(!0,c);var d=f.getLostPoint(this);(0==c||a>d)&&(a=d,b=c)}return b},createMovieClip:function(a,b,c){var d=a.createEmptyMovieClip(b,c),e=1;this.make();for(var f=0;f<this.modules.length;f++)for(var g=f*e,h=0;h<this.modules[f].length;h++){var i=h*e,j=this.modules[f][h];j&&(d.beginFill(0,100),d.moveTo(i,g),d.lineTo(i+e,g),d.lineTo(i+e,g+e),d.lineTo(i,g+e),d.endFill())}return d},setupTimingPattern:function(){for(var a=8;a<this.moduleCount-8;a++)null==this.modules[a][6]&&(this.modules[a][6]=0==a%2);for(var b=8;b<this.moduleCount-8;b++)null==this.modules[6][b]&&(this.modules[6][b]=0==b%2)},setupPositionAdjustPattern:function(){for(var a=f.getPatternPosition(this.typeNumber),b=0;b<a.length;b++)for(var c=0;c<a.length;c++){var d=a[b],e=a[c];if(null==this.modules[d][e])for(var g=-2;2>=g;g++)for(var h=-2;2>=h;h++)this.modules[d+g][e+h]=-2==g||2==g||-2==h||2==h||0==g&&0==h?!0:!1}},setupTypeNumber:function(a){for(var b=f.getBCHTypeNumber(this.typeNumber),c=0;18>c;c++){var d=!a&&1==(1&b>>c);this.modules[Math.floor(c/3)][c%3+this.moduleCount-8-3]=d}for(var c=0;18>c;c++){var d=!a&&1==(1&b>>c);this.modules[c%3+this.moduleCount-8-3][Math.floor(c/3)]=d}},setupTypeInfo:function(a,b){for(var c=this.errorCorrectLevel<<3|b,d=f.getBCHTypeInfo(c),e=0;15>e;e++){var g=!a&&1==(1&d>>e);6>e?this.modules[e][8]=g:8>e?this.modules[e+1][8]=g:this.modules[this.moduleCount-15+e][8]=g}for(var e=0;15>e;e++){var g=!a&&1==(1&d>>e);8>e?this.modules[8][this.moduleCount-e-1]=g:9>e?this.modules[8][15-e-1+1]=g:this.modules[8][15-e-1]=g}this.modules[this.moduleCount-8][8]=!a},mapData:function(a,b){for(var c=-1,d=this.moduleCount-1,e=7,g=0,h=this.moduleCount-1;h>0;h-=2)for(6==h&&h--;;){for(var i=0;2>i;i++)if(null==this.modules[d][h-i]){var j=!1;g<a.length&&(j=1==(1&a[g]>>>e));var k=f.getMask(b,d,h-i);k&&(j=!j),this.modules[d][h-i]=j,e--,-1==e&&(g++,e=7)}if(d+=c,0>d||this.moduleCount<=d){d-=c,c=-c;break}}}},b.PAD0=236,b.PAD1=17,b.createData=function(a,c,d){for(var e=j.getRSBlocks(a,c),g=new k,h=0;h<d.length;h++){var i=d[h];g.put(i.mode,4),g.put(i.getLength(),f.getLengthInBits(i.mode,a)),i.write(g)}for(var l=0,h=0;h<e.length;h++)l+=e[h].dataCount;if(g.getLengthInBits()>8*l)throw new Error("code length overflow. ("+g.getLengthInBits()+">"+8*l+")");for(g.getLengthInBits()+4<=8*l&&g.put(0,4);0!=g.getLengthInBits()%8;)g.putBit(!1);for(;;){if(g.getLengthInBits()>=8*l)break;if(g.put(b.PAD0,8),g.getLengthInBits()>=8*l)break;g.put(b.PAD1,8)}return b.createBytes(g,e)},b.createBytes=function(a,b){for(var c=0,d=0,e=0,g=new Array(b.length),h=new Array(b.length),j=0;j<b.length;j++){var k=b[j].dataCount,l=b[j].totalCount-k;d=Math.max(d,k),e=Math.max(e,l),g[j]=new Array(k);for(var m=0;m<g[j].length;m++)g[j][m]=255&a.buffer[m+c];c+=k;var n=f.getErrorCorrectPolynomial(l),o=new i(g[j],n.getLength()-1),p=o.mod(n);h[j]=new Array(n.getLength()-1);for(var m=0;m<h[j].length;m++){var q=m+p.getLength()-h[j].length;h[j][m]=q>=0?p.get(q):0}}for(var r=0,m=0;m<b.length;m++)r+=b[m].totalCount;for(var s=new Array(r),t=0,m=0;d>m;m++)for(var j=0;j<b.length;j++)m<g[j].length&&(s[t++]=g[j][m]);for(var m=0;e>m;m++)for(var j=0;j<b.length;j++)m<h[j].length&&(s[t++]=h[j][m]);return s};for(var c={MODE_NUMBER:1,MODE_ALPHA_NUM:2,MODE_8BIT_BYTE:4,MODE_KANJI:8},d={L:1,M:0,Q:3,H:2},e={PATTERN000:0,PATTERN001:1,PATTERN010:2,PATTERN011:3,PATTERN100:4,PATTERN101:5,PATTERN110:6,PATTERN111:7},f={PATTERN_POSITION_TABLE:[[],[6,18],[6,22],[6,26],[6,30],[6,34],[6,22,38],[6,24,42],[6,26,46],[6,28,50],[6,30,54],[6,32,58],[6,34,62],[6,26,46,66],[6,26,48,70],[6,26,50,74],[6,30,54,78],[6,30,56,82],[6,30,58,86],[6,34,62,90],[6,28,50,72,94],[6,26,50,74,98],[6,30,54,78,102],[6,28,54,80,106],[6,32,58,84,110],[6,30,58,86,114],[6,34,62,90,118],[6,26,50,74,98,122],[6,30,54,78,102,126],[6,26,52,78,104,130],[6,30,56,82,108,134],[6,34,60,86,112,138],[6,30,58,86,114,142],[6,34,62,90,118,146],[6,30,54,78,102,126,150],[6,24,50,76,102,128,154],[6,28,54,80,106,132,158],[6,32,58,84,110,136,162],[6,26,54,82,110,138,166],[6,30,58,86,114,142,170]],G15:1335,G18:7973,G15_MASK:21522,getBCHTypeInfo:function(a){for(var b=a<<10;f.getBCHDigit(b)-f.getBCHDigit(f.G15)>=0;)b^=f.G15<<f.getBCHDigit(b)-f.getBCHDigit(f.G15);return(a<<10|b)^f.G15_MASK},getBCHTypeNumber:function(a){for(var b=a<<12;f.getBCHDigit(b)-f.getBCHDigit(f.G18)>=0;)b^=f.G18<<f.getBCHDigit(b)-f.getBCHDigit(f.G18);return a<<12|b},getBCHDigit:function(a){for(var b=0;0!=a;)b++,a>>>=1;return b},getPatternPosition:function(a){return f.PATTERN_POSITION_TABLE[a-1]},getMask:function(a,b,c){switch(a){case e.PATTERN000:return 0==(b+c)%2;case e.PATTERN001:return 0==b%2;case e.PATTERN010:return 0==c%3;case e.PATTERN011:return 0==(b+c)%3;case e.PATTERN100:return 0==(Math.floor(b/2)+Math.floor(c/3))%2;case e.PATTERN101:return 0==b*c%2+b*c%3;case e.PATTERN110:return 0==(b*c%2+b*c%3)%2;case e.PATTERN111:return 0==(b*c%3+(b+c)%2)%2;default:throw new Error("bad maskPattern:"+a)}},getErrorCorrectPolynomial:function(a){for(var b=new i([1],0),c=0;a>c;c++)b=b.multiply(new i([1,g.gexp(c)],0));return b},getLengthInBits:function(a,b){if(b>=1&&10>b)switch(a){case c.MODE_NUMBER:return 10;case c.MODE_ALPHA_NUM:return 9;case c.MODE_8BIT_BYTE:return 8;case c.MODE_KANJI:return 8;default:throw new Error("mode:"+a)}else if(27>b)switch(a){case c.MODE_NUMBER:return 12;case c.MODE_ALPHA_NUM:return 11;case c.MODE_8BIT_BYTE:return 16;case c.MODE_KANJI:return 10;default:throw new Error("mode:"+a)}else{if(!(41>b))throw new Error("type:"+b);switch(a){case c.MODE_NUMBER:return 14;case c.MODE_ALPHA_NUM:return 13;case c.MODE_8BIT_BYTE:return 16;case c.MODE_KANJI:return 12;default:throw new Error("mode:"+a)}}},getLostPoint:function(a){for(var b=a.getModuleCount(),c=0,d=0;b>d;d++)for(var e=0;b>e;e++){for(var f=0,g=a.isDark(d,e),h=-1;1>=h;h++)if(!(0>d+h||d+h>=b))for(var i=-1;1>=i;i++)0>e+i||e+i>=b||(0!=h||0!=i)&&g==a.isDark(d+h,e+i)&&f++;f>5&&(c+=3+f-5)}for(var d=0;b-1>d;d++)for(var e=0;b-1>e;e++){var j=0;a.isDark(d,e)&&j++,a.isDark(d+1,e)&&j++,a.isDark(d,e+1)&&j++,a.isDark(d+1,e+1)&&j++,(0==j||4==j)&&(c+=3)}for(var d=0;b>d;d++)for(var e=0;b-6>e;e++)a.isDark(d,e)&&!a.isDark(d,e+1)&&a.isDark(d,e+2)&&a.isDark(d,e+3)&&a.isDark(d,e+4)&&!a.isDark(d,e+5)&&a.isDark(d,e+6)&&(c+=40);for(var e=0;b>e;e++)for(var d=0;b-6>d;d++)a.isDark(d,e)&&!a.isDark(d+1,e)&&a.isDark(d+2,e)&&a.isDark(d+3,e)&&a.isDark(d+4,e)&&!a.isDark(d+5,e)&&a.isDark(d+6,e)&&(c+=40);for(var k=0,e=0;b>e;e++)for(var d=0;b>d;d++)a.isDark(d,e)&&k++;var l=Math.abs(100*k/b/b-50)/5;return c+=10*l}},g={glog:function(a){if(1>a)throw new Error("glog("+a+")");return g.LOG_TABLE[a]},gexp:function(a){for(;0>a;)a+=255;for(;a>=256;)a-=255;return g.EXP_TABLE[a]},EXP_TABLE:new Array(256),LOG_TABLE:new Array(256)},h=0;8>h;h++)g.EXP_TABLE[h]=1<<h;for(var h=8;256>h;h++)g.EXP_TABLE[h]=g.EXP_TABLE[h-4]^g.EXP_TABLE[h-5]^g.EXP_TABLE[h-6]^g.EXP_TABLE[h-8];for(var h=0;255>h;h++)g.LOG_TABLE[g.EXP_TABLE[h]]=h;i.prototype={get:function(a){return this.num[a]},getLength:function(){return this.num.length},multiply:function(a){for(var b=new Array(this.getLength()+a.getLength()-1),c=0;c<this.getLength();c++)for(var d=0;d<a.getLength();d++)b[c+d]^=g.gexp(g.glog(this.get(c))+g.glog(a.get(d)));return new i(b,0)},mod:function(a){if(this.getLength()-a.getLength()<0)return this;for(var b=g.glog(this.get(0))-g.glog(a.get(0)),c=new Array(this.getLength()),d=0;d<this.getLength();d++)c[d]=this.get(d);for(var d=0;d<a.getLength();d++)c[d]^=g.gexp(g.glog(a.get(d))+b);return new i(c,0).mod(a)}},j.RS_BLOCK_TABLE=[[1,26,19],[1,26,16],[1,26,13],[1,26,9],[1,44,34],[1,44,28],[1,44,22],[1,44,16],[1,70,55],[1,70,44],[2,35,17],[2,35,13],[1,100,80],[2,50,32],[2,50,24],[4,25,9],[1,134,108],[2,67,43],[2,33,15,2,34,16],[2,33,11,2,34,12],[2,86,68],[4,43,27],[4,43,19],[4,43,15],[2,98,78],[4,49,31],[2,32,14,4,33,15],[4,39,13,1,40,14],[2,121,97],[2,60,38,2,61,39],[4,40,18,2,41,19],[4,40,14,2,41,15],[2,146,116],[3,58,36,2,59,37],[4,36,16,4,37,17],[4,36,12,4,37,13],[2,86,68,2,87,69],[4,69,43,1,70,44],[6,43,19,2,44,20],[6,43,15,2,44,16],[4,101,81],[1,80,50,4,81,51],[4,50,22,4,51,23],[3,36,12,8,37,13],[2,116,92,2,117,93],[6,58,36,2,59,37],[4,46,20,6,47,21],[7,42,14,4,43,15],[4,133,107],[8,59,37,1,60,38],[8,44,20,4,45,21],[12,33,11,4,34,12],[3,145,115,1,146,116],[4,64,40,5,65,41],[11,36,16,5,37,17],[11,36,12,5,37,13],[5,109,87,1,110,88],[5,65,41,5,66,42],[5,54,24,7,55,25],[11,36,12],[5,122,98,1,123,99],[7,73,45,3,74,46],[15,43,19,2,44,20],[3,45,15,13,46,16],[1,135,107,5,136,108],[10,74,46,1,75,47],[1,50,22,15,51,23],[2,42,14,17,43,15],[5,150,120,1,151,121],[9,69,43,4,70,44],[17,50,22,1,51,23],[2,42,14,19,43,15],[3,141,113,4,142,114],[3,70,44,11,71,45],[17,47,21,4,48,22],[9,39,13,16,40,14],[3,135,107,5,136,108],[3,67,41,13,68,42],[15,54,24,5,55,25],[15,43,15,10,44,16],[4,144,116,4,145,117],[17,68,42],[17,50,22,6,51,23],[19,46,16,6,47,17],[2,139,111,7,140,112],[17,74,46],[7,54,24,16,55,25],[34,37,13],[4,151,121,5,152,122],[4,75,47,14,76,48],[11,54,24,14,55,25],[16,45,15,14,46,16],[6,147,117,4,148,118],[6,73,45,14,74,46],[11,54,24,16,55,25],[30,46,16,2,47,17],[8,132,106,4,133,107],[8,75,47,13,76,48],[7,54,24,22,55,25],[22,45,15,13,46,16],[10,142,114,2,143,115],[19,74,46,4,75,47],[28,50,22,6,51,23],[33,46,16,4,47,17],[8,152,122,4,153,123],[22,73,45,3,74,46],[8,53,23,26,54,24],[12,45,15,28,46,16],[3,147,117,10,148,118],[3,73,45,23,74,46],[4,54,24,31,55,25],[11,45,15,31,46,16],[7,146,116,7,147,117],[21,73,45,7,74,46],[1,53,23,37,54,24],[19,45,15,26,46,16],[5,145,115,10,146,116],[19,75,47,10,76,48],[15,54,24,25,55,25],[23,45,15,25,46,16],[13,145,115,3,146,116],[2,74,46,29,75,47],[42,54,24,1,55,25],[23,45,15,28,46,16],[17,145,115],[10,74,46,23,75,47],[10,54,24,35,55,25],[19,45,15,35,46,16],[17,145,115,1,146,116],[14,74,46,21,75,47],[29,54,24,19,55,25],[11,45,15,46,46,16],[13,145,115,6,146,116],[14,74,46,23,75,47],[44,54,24,7,55,25],[59,46,16,1,47,17],[12,151,121,7,152,122],[12,75,47,26,76,48],[39,54,24,14,55,25],[22,45,15,41,46,16],[6,151,121,14,152,122],[6,75,47,34,76,48],[46,54,24,10,55,25],[2,45,15,64,46,16],[17,152,122,4,153,123],[29,74,46,14,75,47],[49,54,24,10,55,25],[24,45,15,46,46,16],[4,152,122,18,153,123],[13,74,46,32,75,47],[48,54,24,14,55,25],[42,45,15,32,46,16],[20,147,117,4,148,118],[40,75,47,7,76,48],[43,54,24,22,55,25],[10,45,15,67,46,16],[19,148,118,6,149,119],[18,75,47,31,76,48],[34,54,24,34,55,25],[20,45,15,61,46,16]],j.getRSBlocks=function(a,b){var c=j.getRsBlockTable(a,b);if(void 0==c)throw new Error("bad rs block @ typeNumber:"+a+"/errorCorrectLevel:"+b);for(var d=c.length/3,e=[],f=0;d>f;f++)for(var g=c[3*f+0],h=c[3*f+1],i=c[3*f+2],k=0;g>k;k++)e.push(new j(h,i));return e},j.getRsBlockTable=function(a,b){switch(b){case d.L:return j.RS_BLOCK_TABLE[4*(a-1)+0];case d.M:return j.RS_BLOCK_TABLE[4*(a-1)+1];case d.Q:return j.RS_BLOCK_TABLE[4*(a-1)+2];case d.H:return j.RS_BLOCK_TABLE[4*(a-1)+3];default:return void 0}},k.prototype={get:function(a){var b=Math.floor(a/8);return 1==(1&this.buffer[b]>>>7-a%8)},put:function(a,b){for(var c=0;b>c;c++)this.putBit(1==(1&a>>>b-c-1))},getLengthInBits:function(){return this.length},putBit:function(a){var b=Math.floor(this.length/8);this.buffer.length<=b&&this.buffer.push(0),a&&(this.buffer[b]|=128>>>this.length%8),this.length++}};var l=[[17,14,11,7],[32,26,20,14],[53,42,32,24],[78,62,46,34],[106,84,60,44],[134,106,74,58],[154,122,86,64],[192,152,108,84],[230,180,130,98],[271,213,151,119],[321,251,177,137],[367,287,203,155],[425,331,241,177],[458,362,258,194],[520,412,292,220],[586,450,322,250],[644,504,364,280],[718,560,394,310],[792,624,442,338],[858,666,482,382],[929,711,509,403],[1003,779,565,439],[1091,857,611,461],[1171,911,661,511],[1273,997,715,535],[1367,1059,751,593],[1465,1125,805,625],[1528,1190,868,658],[1628,1264,908,698],[1732,1370,982,742],[1840,1452,1030,790],[1952,1538,1112,842],[2068,1628,1168,898],[2188,1722,1228,958],[2303,1809,1283,983],[2431,1911,1351,1051],[2563,1989,1423,1093],[2699,2099,1499,1139],[2809,2213,1579,1219],[2953,2331,1663,1273]],o=function(){var a=function(a,b){this._el=a,this._htOption=b};return a.prototype.draw=function(a){function g(a,b){var c=document.createElementNS("http://www.w3.org/2000/svg",a);for(var d in b)b.hasOwnProperty(d)&&c.setAttribute(d,b[d]);return c}var b=this._htOption,c=this._el,d=a.getModuleCount();Math.floor(b.width/d),Math.floor(b.height/d),this.clear();var h=g("svg",{viewBox:"0 0 "+String(d)+" "+String(d),width:"100%",height:"100%",fill:b.colorLight});h.setAttributeNS("http://www.w3.org/2000/xmlns/","xmlns:xlink","http://www.w3.org/1999/xlink"),c.appendChild(h),h.appendChild(g("rect",{fill:b.colorDark,width:"1",height:"1",id:"template"}));for(var i=0;d>i;i++)for(var j=0;d>j;j++)if(a.isDark(i,j)){var k=g("use",{x:String(i),y:String(j)});k.setAttributeNS("http://www.w3.org/1999/xlink","href","#template"),h.appendChild(k)}},a.prototype.clear=function(){for(;this._el.hasChildNodes();)this._el.removeChild(this._el.lastChild)},a}(),p="svg"===document.documentElement.tagName.toLowerCase(),q=p?o:m()?function(){function a(){this._elImage.src=this._elCanvas.toDataURL("image/png"),this._elImage.style.display="block",this._elCanvas.style.display="none"}function d(a,b){var c=this;if(c._fFail=b,c._fSuccess=a,null===c._bSupportDataURI){var d=document.createElement("img"),e=function(){c._bSupportDataURI=!1,c._fFail&&_fFail.call(c)},f=function(){c._bSupportDataURI=!0,c._fSuccess&&c._fSuccess.call(c)};return d.onabort=e,d.onerror=e,d.onload=f,d.src="data:image/gif;base64,iVBORw0KGgoAAAANSUhEUgAAAAUAAAAFCAYAAACNbyblAAAAHElEQVQI12P4//8/w38GIAXDIBKE0DHxgljNBAAO9TXL0Y4OHwAAAABJRU5ErkJggg==",void 0}c._bSupportDataURI===!0&&c._fSuccess?c._fSuccess.call(c):c._bSupportDataURI===!1&&c._fFail&&c._fFail.call(c)}if(this._android&&this._android<=2.1){var b=1/window.devicePixelRatio,c=CanvasRenderingContext2D.prototype.drawImage;CanvasRenderingContext2D.prototype.drawImage=function(a,d,e,f,g,h,i,j){if("nodeName"in a&&/img/i.test(a.nodeName))for(var l=arguments.length-1;l>=1;l--)arguments[l]=arguments[l]*b;else"undefined"==typeof j&&(arguments[1]*=b,arguments[2]*=b,arguments[3]*=b,arguments[4]*=b);c.apply(this,arguments)}}var e=function(a,b){this._bIsPainted=!1,this._android=n(),this._htOption=b,this._elCanvas=document.createElement("canvas"),this._elCanvas.width=b.width,this._elCanvas.height=b.height,a.appendChild(this._elCanvas),this._el=a,this._oContext=this._elCanvas.getContext("2d"),this._bIsPainted=!1,this._elImage=document.createElement("img"),this._elImage.style.display="none",this._el.appendChild(this._elImage),this._bSupportDataURI=null};return e.prototype.draw=function(a){var b=this._elImage,c=this._oContext,d=this._htOption,e=a.getModuleCount(),f=d.width/e,g=d.height/e,h=Math.round(f),i=Math.round(g);b.style.display="none",this.clear();for(var j=0;e>j;j++)for(var k=0;e>k;k++){var l=a.isDark(j,k),m=k*f,n=j*g;c.strokeStyle=l?d.colorDark:d.colorLight,c.lineWidth=1,c.fillStyle=l?d.colorDark:d.colorLight,c.fillRect(m,n,f,g),c.strokeRect(Math.floor(m)+.5,Math.floor(n)+.5,h,i),c.strokeRect(Math.ceil(m)-.5,Math.ceil(n)-.5,h,i)}this._bIsPainted=!0},e.prototype.makeImage=function(){this._bIsPainted&&d.call(this,a)},e.prototype.isPainted=function(){return this._bIsPainted},e.prototype.clear=function(){this._oContext.clearRect(0,0,this._elCanvas.width,this._elCanvas.height),this._bIsPainted=!1},e.prototype.round=function(a){return a?Math.floor(1e3*a)/1e3:a},e}():function(){var a=function(a,b){this._el=a,this._htOption=b};return a.prototype.draw=function(a){for(var b=this._htOption,c=this._el,d=a.getModuleCount(),e=Math.floor(b.width/d),f=Math.floor(b.height/d),g=['<table style="border:0;border-collapse:collapse;">'],h=0;d>h;h++){g.push("<tr>");for(var i=0;d>i;i++)g.push('<td style="border:0;border-collapse:collapse;padding:0;margin:0;width:'+e+"px;height:"+f+"px;background-color:"+(a.isDark(h,i)?b.colorDark:b.colorLight)+';"></td>');g.push("</tr>")}g.push("</table>"),c.innerHTML=g.join("");var j=c.childNodes[0],k=(b.width-j.offsetWidth)/2,l=(b.height-j.offsetHeight)/2;k>0&&l>0&&(j.style.margin=l+"px "+k+"px")},a.prototype.clear=function(){this._el.innerHTML=""},a}();QRCode=function(a,b){if(this._htOption={width:256,height:256,typeNumber:4,colorDark:"#000000",colorLight:"#ffffff",correctLevel:d.H},"string"==typeof b&&(b={text:b}),b)for(var c in b)this._htOption[c]=b[c];"string"==typeof a&&(a=document.getElementById(a)),this._android=n(),this._el=a,this._oQRCode=null,this._oDrawing=new q(this._el,this._htOption),this._htOption.text&&this.makeCode(this._htOption.text)},QRCode.prototype.makeCode=function(a){this._oQRCode=new b(r(a,this._htOption.correctLevel),this._htOption.correctLevel),this._oQRCode.addData(a),this._oQRCode.make(),this._el.title=a,this._oDrawing.draw(this._oQRCode),this.makeImage()},QRCode.prototype.makeImage=function(){"function"==typeof this._oDrawing.makeImage&&(!this._android||this._android>=3)&&this._oDrawing.makeImage()},QRCode.prototype.clear=function(){this._oDrawing.clear()},QRCode.CorrectLevel=d}();]]>
				</script>			
        <style type="text/css">
          body {background-color: #FFFFFF;font-family: Calibri !important;font-size: 14px;color: #0D4BA2;margin:0px}
          #container{width:800px; border-spacing: 0px;font-size: 14px;}
          .containerTr{float:left;border-spacing: 0px;font-size: 14px;}
          .invoiceLineMainTr{border-spacing: 0px;font-size: 14px}
          #invoiceTop{width:790px;font-size: 14px;}
          .capital{text-transform:capitalize;font-size: 14px;}
          .lower{text-transform:lowercase;font-size: 14px;}
          .invoiceCompany{width:800px;font-size: 14px;}
          .companyLogo{width:175px;font-size: 14px;}
          .companyInfo{width:520px;font-size: 14px;}
          #companyInfoUl{list-style-type:none;padding: 0px;font-size: 14px;}
          #companyInfoUl li{float:left;padding-top: 2px;font-size: 14px;}
          .companyAdres{width:100% !important;text-transform:capitalize;font-size: 14px;}
          .companyNameLineTbl{height:40px;width:800px;background:#5C6582;border: none;font-size: 14px;border-spacing: 0px;}
          .companyNameColor{width:10px;background:#E38F15;height: 40px;font-size: 14px;}
          .companyNameP{color: #FFF;font-weight: bold;font-size: 17px;padding-left: 10px;}
          .invoiceInfo{width:800px;font-size: 14px;}
          .invoiceCustomer{float:left;width:40%;font-size: 14px;}
          .invoiceLogo{float:left;width:20%;font-size: 14px;}
          .invoiceLogo img{width: 91px;font-size: 14px;}
          .invoiceDetails{float:left;width:39%;font-size: 14px;}
          .customerTitle{    font-weight:bold;color:#5C6582;    font-size: 14px;text-transform:capitalize;}
          #companyInfoTbl{width:100%;font-size: 14px;}
          .lbl{font-weight:bold;color:#5C6582;font-size: 14px;text-transform:none !important;}
          #eInvoiceTitle{color: #5C6582 !important;text-transform: none !important;margin: 0px;font-size: 12px;}
          #invoiceDetailTbl {margin-left: 5px;padding-left: 10px;font-size: 14px;border-left: 15px solid #DCDCDB;}
          .invoiceID{padding-left: 5px;font-weight:bold;font-size: 15px;}
          .invoiceDetailColor{color:#5C6582;font-weight:bold;font-size: 14px;}
          #ettn{border-top: 1px dashed #5C6582;border-bottom: 1px dashed #5C6582;font-size: 14px;height: 30px;width: 800px;}
          #ettn p{margin:0px;padding-top: 9px;padding-left: 6px;font-size: 14px;}
          #invoiceLines{margin-top:10px;font-size: 14px;}
          #lineTable{font-size: 14px;border: 1px solid #DCDCDB;text-align: left;border-collapse:collapse; color:#414141;}
          #lineTable th{height: 30px;text-align:center;padding: 3px;border: 1px solid #DCDCDB;font-size: 14px;font-weight: bold;}
          #lineTable td{padding: 1px;border: 1px solid #DCDCDB;font-size: 10px;}
          #lineTable tr{padding: 0px;border: none;background-color: #fff;height: 25px;font-size: 14px;}
          .coloredTr{    background-color: #f6f6f6 !important;font-size: 14px;}
          #invoiceTotal{width: 800px;font-size: 14px;}
          #budgetContainerTable{margin-top:5px;float:right;font-size: 14px;border: 1px solid #DCDCDB;text-align: left;border-collapse: collapse;color:#414141;}
          #budgetContainerTable tr{padding: 0px;border: none;background-color: #fff;font-size: 14px;}
          #budgetContainerTable td{border: 1px solid #DCDCDB;font-size: 14px;width:100px;text-align:right;height: 17px;}
          #budgetContainerTable th{text-align:left;border-bottom: 1px solid #DCDCDB;font-weight: bold;height: 19px;padding-left: 4px;padding-right: 4px;font-size: 11px;}
          .notesMainTr{border-spacing: 0px;height: 80px;font-size: 14px;position: static;bottom: 100px;}
          #notes{width:800px;font-size: 14px;border: 0px solid #DCDCDB;}
          #notesTable{width: 100%;padding: 8px;font-size: 14px;}
          .BankaTr{border-spacing: 0px;height: 80px;font-size: 14px;position: static;bottom: 20px;}
          #banka{width:800px;font-size: 14px;text-align:center;}
          #banka th{background-color: #E38F15;color:white;height: 15px;text-align:center;padding: 3px;border: none;font-size: 14px;font-weight: bold;}
          .noteLbl{width: 16%;font-weight: bold;color: #5C6582;font-size: 14px;}
          .pageInfo{height: 20px;position: static;bottom: 0px;font-size: 14px;}
          .bck{

  background-image: url('data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAs8AAAHbBAMAAADG82qUAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAwUExURQAAFwAANTc6YhETRh4hSiEjSz5AZWFieFFSbnR0iX+Akp+grYiJmJeYqKmptf///64mZ7AAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAYdEVYdFNvZnR3YXJlAFBhaW50Lk5FVCA1LjEuOWxu2j4AAAC2ZVhJZklJKgAIAAAABQAaAQUAAQAAAEoAAAAbAQUAAQAAAFIAAAAoAQMAAQAAAAIAAAAxAQIAEAAAAFoAAABphwQAAQAAAGoAAAAAAAAAYAAAAAEAAABgAAAAAQAAAFBhaW50Lk5FVCA1LjEuOQADAACQBwAEAAAAMDIzMAGgAwABAAAAAQAAAAWgBAABAAAAlAAAAAAAAAACAAEAAgAEAAAAUjk4AAIABwAEAAAAMDEwMAAAAABMz8BIJY/XoAAADLBJREFUeNrt3d1znFUBx/HkVi/oyWbzUkJiyrS0FshsdjctWqc+2V0r3sDJc0KnFafTXrQWnGbam7SIZlpGSlHJCMxYVMydglJzS52BXBaxmMsCtuZOHKUsd2rfjk9KTUuyyZ7nec75Pc9uft+/IPuZM+c55zwvaRllTlOder5PW5L+Q5q+AqExeYTG9GiV0JDkHKEhySlCQ5KThIbkbyY0JLWN0Ji6CY2pk9CYOqqEhjQ4S2hIlSlCQ6pMEhqSGiA0JH87oSGpuwkNSa0lNCS1ldCQ1CChMUlCYyI0KFklNCRvltCQvAlCQ5JjhIak+giN6S5CYyI0qC8SGpL6AqExdRIaUxuhMXmExiQJjenrhMYkZwgNyZsmNCRvgtCQSgOExrSd0JgIjUkRGpP/NUJD8rcRGpLaTWhIahehIamdhMa0hdCYOgmNidCgCA2qi9CYBgkNSRUIjUkSGhOhQT1aJTSkR+cIDcmbIjQkb4LQkCqThIZEaFCK0Jgk52hMkqsOTBzRoAgNSvJiiMl/hNCQVB+hMREaE0c0KP9BQkOShwgNSb5AaEhyjNCQ/AFCQ+KqA9VdhIbEEQ1K9RIaEjcsoLhhAcXzaFBcR4PyueoARWhQhMbEORoUVx2g+FwHKEKD4sE/KH8PoTFx1YGJD6KD4vPRoOQsoSERGpScJjQkvjkLqsIRDUkN8qV7TCV+rwOTR2hMhAZVJjQmfvcOFL/kCKqb0Jg4dYD6JqEh8Rv/oBT/PQgm1UdoSIQGpR4hNCQ5SWhIkv84EhOhQREaVGWK0JAqc4SG5PEfsGOShMZUIjSmTkJjWktoTITGpAiNyX+A0JDkGKEh+XsIjWmA0JDUBKEhyRlCQ5JVQkPyNKEhdREaUzehISlCY1K7CQ3Jf5DQkOZ34IQGVCY0pvIEoSHNbwwJDUhqQkMqERpTJ6Ex9RAakiI0pvl74IQGJCcJDYnQoCpThIZUqRIa0vwdQ0ID+gahMfUQGlMvoSGp7YSGJCcIDUnOEhpSidCYujShIXUSGpLaQmhI/mZCQ7r5mBKhAY0RGtL8+yuEBiQ1oSENExpTD6Ex9RIakj9AaEhyitCQbh2SEtp1Q1VCQ7p1dkdox6mHCA3p5iuGhHbfwuqO0G6rTBAakqcJDalCaExfITSmPkJD8scIDWnhpIPQbpNVQkNaOOkgtNt6CA1JfZvQkOQEoSF5s4SGNFQlNKQuTWhE/v2EhnT71J/QTitPEhpSXhMa0gihIalthMbUR2hI/gShId1xGE1olw1pQkO6h9CQbn0QhdCuk9OEhuTNEBpSpyY0pB5CQ5KThIa06FpIaFcNzRAa0qJrIaEd9f8v/BDacYuvhYR21OAsoSENakIjUrsIDcnfTmhI5WlCQ6poQiNSOwgNSfURGpI/RWhIUhMaUjehIaleQkP6/MNghHZWjSma0C7qJjSmXkJDktOEhpSvEhpSrSma0PartYomtINqTtGEtt9gldCQ1mpCI1ryRAeh3eRNExpSlyY0ItVDaEhygtCQSrOEhtSpCY1IHiI0JDlFaEgdmtCI/McJDcmfJDSk4iyhEanlFneEtpv/JKEhLbf/JrTlll3cEdpq6n5CQ5JjhIbUpgmNSO0mNKSVZg5CWyxbJTSkXZrQiOQAoSFlZwgN6WFNaEQrzxyEtlb7HKEh7dCERlRn5iC0rfJzhEaktmhCI/IHCA0pM0doROphTWhE9dYchLZU+wyhEalv1XMmtJVWvLdCaHu11XUmtI3U44SGJCcJDclg5iC0hfwHCA1phWdICW0x1WXgTOj4+YcIDakwS2hEfreJM6Fj55tcCgkdv466B3eEtpE0WUQTOn4Vo0shoWPXaeZM6JgZ7QoJHb/hKqERLfdNMEJbLjdNaEg7TJ0JHSuDm7KEtlGX6aWQ0PH6jrEzoePkGe4KCR0vtdbcmdAxUgZPGRDaQiZPGRA6fvIFQkNSZif+hI6Zf3cYZ0JHrhRibUfo6KmtoZwJHbWc6Yk/oeNV9zUsQltJ7iE0IhVqs0LoyKknCQ0pE25tR+iIyc1hnQkdrdADmtBRkmEOogkdvbbwA5rQUXoovDOhI5SbIjQiP+zum9DRMn6AlNCxMnw5iNCxizJDEzp8HZGcCR22SEsOQodvZzRnQocsZ/6gLqFj5Ec45SB0hFSkNTShwyZN3yokdLyKxu8GETpOKvqAJnSYRPQBTegwfTm6M6FDFGdAE9o80y9zEDpuEe4UEjp8Xm8cZ0KbpraavyVL6Bj5X43lTGjDfKPvYhI6fhHP+wkdLhl3QBParGyspR2hTVvxX6sT2loqG+olWUJHrRzqrW9CR021xdurENqwWKd2hDZvkwVnQtdNiXr/E5LQVir90IYzoevld1i4EhK6bkrE3hMS2qjv2XEm9Mr5WTsTB6HrVIh7Okpoo+I8mkRo85SIf5hEaJN+as2Z0CskQ39mhtBRUlHerSd0+KSVwyRC1yvG0/2EDtOIjVNoQtctd49VZ0IvU7RvRRA6dGE/PUroaImoL8gSOlybbB3aEXqlfCv3vQldt6K1w1FCr5Rnd6tC6GVy4kzopQ3bXtkRulZKhP+SLqGj9IQTZ0IvSob/BDehI2T3sJ/Qy+bF+YABoY3LRf42FaHDpHZaeUKX0HWSwsHWm9BLG/m1O2dC3y4X7XvFhA6ZuwXHLehi0r8wHflZ+2fQn4furyT9G9OQ52ynsgD9kaD06OjwD9w6B9D6nVzSvzLxlIj1BTBDaH06s+rH9E9cO9+E1kdE0j800ZTosn7Tuzb01RPtSf/YRKHtP1ywDLS+uj6f9K9NLi/jcOe9CFpfGS2s1nna3+ruJGkptP5vsZD0L07IWfwY4bwArf+dXZVbRL8dMW/cCR1Il5P+1fhU0f3CbjG0/k/7qpP2ha1XvcNA63+0r7oL4vOAhd1SaP33TNI/HJoSTh7+MoDWb66uMf0EbDwvhtZvrp7NeLDxtvemd2hofWH1zB4HgeN5KfRqGdNKuD7prwetL6wKaYUdz7WgA+mmvyIG49ntHUIjaP1B00uXDoKZa0PrD3JNfe6hRAd2fl4WWp+VzSydd/SseQRo/eHebNIcrgrWz5ADaDNo/c/jTXp3S2VQ53Vm0Pra4aaULokt4HVdPWh97aUmfArBb/t+IswrQetrLzbd1sUTbp9kjAatr77WZAtqfwi/rDOB1vqc10S3bJUQrh+wiwyt/9REy7zSJuSxaEho/cfDTXIvoJTEdjAEtL7yclNcEtWwxe+MOoHW118TDX93XOXE7mSWzyGgg4naa/iJemOi04YptL7Y2Ptxb02byxfbLELryw09UY88nbSyMbS+fq5RJ2olWp9PGjkEdLDO+1JDTtSqeF/i03M4aP2vnzXgkwieSHSXEgla33hflBtr86Jyg08nvKqLAq31x/2FRpqpVSYl00ZoaK1fai8lzWeaL4TDz2+4htYfZfxGOdA7kJ7hHAFaX32m0gB3XnzRuvUvSdvGg9b6/ZFc2ge1Kh5IF3MkaH39RH+6B3VOHEzJoi4etNbvnBCpHdQqJ9peTZrVFrS+Pr43tacfG1LIHBla67OnRQr35MFFsOOXSZvahdY33j0uRtM1Vat8+8Y/JC1qHTpY6Z3LZVO1Kc8/lpodt1VorT95OVNKy1UxJ1qGfp80pyvo4Kq4d1Sk4RHfUn7kVIo23Pahg035Y/3JP9DkFzaeSZrSNXSwqj6aS/SouiRa2k+lbofiAFpfff2IaFfJDGuVF9nU7bddQQfUFw8LlcTnglRl5GSKL4HWoYNl9cfHsxJ9BOILMfRUqq+B9qGDrp3YJ4CTdUmI1o0NMZptQ2t9ZfzImvYy4nZXOSey3301tdsT19DBuvr8i6KYczxbq1KhsuHUmQZitg8ddOM3hfUup5ByWZXWnXyjoZidQAddGP+RyCg393E9IQaP/S1pt9C5gdb68vnToujZfo5MBde/tqfSvjepmSvo+c7u2y9FVtn6RmSwAWwZ+lWDzRgLuYSe3zK+/oyoeKIwqmIIl4N1TE60ivsaZi1XI7fQQTf0uXXP9q9pL0W7da7y+UKgLDoac8K4nXPo+W6cf+90brhfiHIpH8zaplOJCoALI+vXrzv5XtJM8YNA3+z6b1/5eb9Y74lMOZcJ5pLa92bU/OUzL/JlX7SIwZPHjr1ypsGH8q1w0J/14fgvTvdn98k1mUpOZIJ1SaYYDNxCpSQyhfL8CFaitXVwwz5VPHDm7Ua98NUKDf1Zl3/353ePbhg/em9m47NStO2/V4gN+/tF23Pjz+0/+calSxf/2kzGN0sG+o7eejtwvzSjP3mr8TYhYUocerVEaFCEBkVoUJ/+D0brDTNscyOcAAAAAElFTkSuQmCC');
  background-size: 360px;
    background-repeat: no-repeat; 
    }
    
    @media print {
  .white-text-section {
    background: #000 !important;
    color: #fff !important;
    -webkit-print-color-adjust: exact;
  }
}
        </style>
        <title>e-Fatura</title>
      </head>
      <body>
        <xsl:variable name="totalInvoiceLine" select="count(n1:Invoice/cac:InvoiceLine)"></xsl:variable>
        <xsl:variable name="invoicePageCount" select="ceiling($totalInvoiceLine div $linePerPage)"></xsl:variable>
        <xsl:call-template name="Paging">
          <xsl:with-param name="count" select="$invoicePageCount" />
        </xsl:call-template>
      </body>
    </html>
  </xsl:template>
  <xsl:template match="dateFormatter">
    <xsl:value-of select="substring(.,9,2)"/>-<xsl:value-of select="substring(.,6,2)"/>-<xsl:value-of select="substring(.,1,4)"/>
  </xsl:template>
  <xsl:template name="Paging">
    <xsl:param name="index" select="1"/>
    <xsl:param name="count" select="1"/>
    <xsl:if test="$index &lt;= $count">
      <xsl:for-each select="$XML">
        <table id="container"   cellpadding="0" cellspacing="0">
          <tr class="containerTr">
            <td>
              <table id="invoiceTop" cellpadding="0" cellspacing="0">
                <tr class="invoiceCompany">
                  <td   class="companyLogo">
                    <table cellpadding="0" cellspacing="0">
                      <tr>
                        <td   style="height:250px;width:450px;vertical-align:top">
                          <img style="width:380px; margin-top:-30px; margin-left:-43px;  z-index:-1;position:absolute;border-radius:25px; "  src="data:image/png;base64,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"/>
                          <table style="width:350px;padding-left:10px" cellpadding="0" cellspacing="0">
                            <tr>
                              <td  style="color:#fff;font-size:27px; 
    color: #fff !important;
    -webkit-print-color-adjust: exact;">
                               <span style="color:#fff;"> Merhaba  , </span>
                              </td>
                            </tr>
                            <tr>
                              <td  style="font-weight:bold;color:#fff;font-size:22px; font-style: italic; 
    color: #fff !important;
    -webkit-print-color-adjust: exact;">
                                <xsl:if test="//n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyIdentification/cbc:ID/@schemeID='VKN'">
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyName/cbc:Name"/>
                                      </xsl:if>
                                      <xsl:if test="//n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyIdentification/cbc:ID/@schemeID='TCKN'">


                                        <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/Title">
                                          <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:Title"/>
                                          <xsl:text>&#160;</xsl:text>
                                        </xsl:if>
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:FirstName"/>
                                        <xsl:text>&#160;</xsl:text>
                                        <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/MiddleName">
                                          <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:MiddleName"/>
                                          <xsl:text>&#160;</xsl:text>
                                        </xsl:if>
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:FamilyName"/>
                                        <xsl:text>&#160;</xsl:text>
                                        <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/NameSuffix">
                                          <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:NameSuffix"/>
                                        </xsl:if>

                                      </xsl:if>
                              </td>
                            </tr>
                            <tr>
                              <td  style="color:#FCC437;font-size:18px; 
    color: #FCC437 !important;
    -webkit-print-color-adjust: exact;">
                                İncinet'li Olduğun İçin
                              </td>
                            </tr>
                            <tr>
                              <td  style="color:#FCC437;font-size:18px; 
    color: #FCC437 !important;
    -webkit-print-color-adjust: exact;">
                                Teşekkürler!
                              </td>
                            </tr>
                            <tr>
                              <td  style="color:#FCC437;font-size:18px; 
    color: #FCC437 !important;
    -webkit-print-color-adjust: exact;">
                                Nice Beraber Günlere!
                              </td>
                            </tr>
                          </table>
                        </td>
                      </tr>
                      <tr>
                        <td>

                          <table cellpadding="0" cellspacing="0" style="padding-left:10px">
                            <tr>
                              <td>

                                <table style="width:455px;" cellpadding="0" cellspacing="0">
                                  <tr>
                                    <td  style="border:2px solid #0D4BA2;border-radius:10px">
                                      <table style="width:130px;">
                                        <tr>
                                          <td>

                                            <span style="font-weight:bold;font-size:18px;color:#0D4BA2">


                                              Ödenecek Tutar
                                            </span>

                                          </td>
                                        </tr>
                                        <tr>
                                          <td style="font-weight:bold;color:#FCC437;font-size:20px">
                                         		<xsl:for-each select="n1:Invoice/cac:LegalMonetaryTotal/cbc:PayableAmount">
                                        												<xsl:call-template name="currencyText"/>
                                        											</xsl:for-each>
                                          </td>
                                        </tr>
                                      </table>
                                    </td>
                                    <td style="width:20px"> </td>
                                    <td  style="border:2px solid #0D4BA2;border-radius:10px;vertical-align:top">
                                    <table style="width:140px;">
                                          <tr>
                                          <td>

                                     <span style="font-weight:bold;font-size:18px;color:#0D4BA2">
                                     Son Ödeme Tarihi 
                                      </span>
                                    </td>
                                    </tr>
                                       <tr>
                                    <td style="font-weight:bold;color:#FCC437;font-size:19px;vertical-align:top">

                                    <xsl:for-each select="n1:Invoice/cac:OrderReference">
  <xsl:if test="normalize-space(cbc:ID) != ''">
    <xsl:value-of select="cbc:ID"/>
  </xsl:if>
</xsl:for-each>
                                    </td>
                                        </tr>
                                      </table>
                                    </td>
                                  </tr>
                                </table>


                              </td>
                            </tr>
                            <tr>
                              <td height="10"></td>
                            </tr> 
                          </table>
                        </td>
                      </tr>
                      <tr>
                        <td>
                               <table style="padding-left:6px;padding-top:0px;color:#0D4BA2" cellpadding="0" cellspacing="0">
                                  <tr>
                                    <td style="font-weight:bold;font-size:12px">
                                      <xsl:if test="//n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyIdentification/cbc:ID/@schemeID='VKN'">
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyName/cbc:Name"/>
                                      </xsl:if>
                                      <xsl:if test="//n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyIdentification/cbc:ID/@schemeID='TCKN'">


                                        <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/Title">
                                          <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:Title"/>
                                          <xsl:text>&#160;</xsl:text>
                                        </xsl:if>
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:FirstName"/>
                                        <xsl:text>&#160;</xsl:text>
                                        <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/MiddleName">
                                          <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:MiddleName"/>
                                          <xsl:text>&#160;</xsl:text>
                                        </xsl:if>
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:FamilyName"/>
                                        <xsl:text>&#160;</xsl:text>
                                        <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/NameSuffix">
                                          <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Person/cbc:NameSuffix"/>
                                        </xsl:if>

                                      </xsl:if>
                                    </td>
                                  </tr>
                                  <tr>
                                    <td style="font-weight:bold;font-size:14px">
                                      <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:StreetName">
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:StreetName"/>
                                        <xsl:text>&#160;</xsl:text>
                                      </xsl:if>
                                      <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:BuildingName">
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:BuildingName"/>
                                        <xsl:text>&#160;</xsl:text>
                                      </xsl:if>
                                      <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:BuildingNumber">
                                        <xsl:text> No:</xsl:text>
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:BuildingNumber"/>
                                        <xsl:text>&#160;</xsl:text>
                                      </xsl:if> 
                                      <xsl:if test="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:PostalZone">
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:PostalZone"/>
                                        <xsl:text>&#160;</xsl:text>
                                      </xsl:if>

                                      <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:CitySubdivisionName"/>
                                      <xsl:text>/</xsl:text>
                                      <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cbc:CityName"/>
                                      <xsl:text>/</xsl:text>
                                      <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PostalAddress/cac:Country/cbc:Name"/>
                                    </td>
                                  </tr>
                                  <tr>
                                    <td style="font-weight:bold;font-size:14px">
                                       <xsl:for-each select="//n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyIdentification">
                                      <xsl:variable name="schemeID" select="cbc:ID/@schemeID"/>
                                      <xsl:if test="$schemeID ='TCKN' or $schemeID ='VKN'">
                                          <xsl:value-of select="$schemeID"/> 
                                       :
                                          <xsl:value-of select="cbc:ID"/> 
                                      </xsl:if>
                                      
                                    </xsl:for-each>
                                      <xsl:if test="//n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Contact/cbc:Telephone !=''">
                                      <xsl:text>&#160;</xsl:text><xsl:text>&#160;</xsl:text>  /<xsl:text>&#160;</xsl:text><xsl:text>&#160;</xsl:text>
                                        Tel : 
                                        <xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:Contact/cbc:Telephone" />
                                      </xsl:if>
                                    </td>
                                  </tr>
                                </table>
                            
                        </td>
                      </tr>
                    </table>
                  </td>
                  <td  align="right" style="vertical-align:top;width:400px" >
                    <table style="padding-top:10px;width:400px" cellpadding="0" cellspacing="0">
                      <tr>
                        <td align="right" style="width:350px">
                           <img align="middle" style="width:300px" alt="E-Fatura Logo" src="data:image/png;base64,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"/>
                         
                        </td>
                      </tr>
                      <tr>
                        <td  style="width:200px" align="right">
                          <table  style="width:400px">
                            <tr>
                              <td align="center"  style="width:100px">
                                
                                 <img   style="width:70px" alt="E-Fatura Logo" src="data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEBLAEsAAD/4QDwRXhpZgAASUkqAAgAAAAKAAABAwABAAAAwAljAAEBAwABAAAAZQlzAAIBAwAEAAAAhgAAAAMBAwABAAAAAQBnAAYBAwABAAAAAgB1ABUBAwABAAAABABzABwBAwABAAAAAQBnADEBAgAcAAAAjgAAADIBAgAUAAAAqgAAAGmHBAABAAAAvgAAAAAAAAAIAAgACAAIAEFkb2JlIFBob3Rvc2hvcCBDUzQgV2luZG93cwAyMDA5OjA4OjI4IDE2OjQ3OjE3AAMAAaADAAEAAAABAP//AqAEAAEAAACWAAAAA6AEAAEAAACRAAAAAAAAAP/bAEMAAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAf/bAEMBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAf/AABEIAGYAaQMBIgACEQEDEQH/xAAfAAABBQEBAQEBAQAAAAAAAAAAAQIDBAUGBwgJCgv/xAC1EAACAQMDAgQDBQUEBAAAAX0BAgMABBEFEiExQQYTUWEHInEUMoGRoQgjQrHBFVLR8CQzYnKCCQoWFxgZGiUmJygpKjQ1Njc4OTpDREVGR0hJSlNUVVZXWFlaY2RlZmdoaWpzdHV2d3h5eoOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4eLj5OXm5+jp6vHy8/T19vf4+fr/xAAfAQADAQEBAQEBAQEBAAAAAAAAAQIDBAUGBwgJCgv/xAC1EQACAQIEBAMEBwUEBAABAncAAQIDEQQFITEGEkFRB2FxEyIygQgUQpGhscEJIzNS8BVictEKFiQ04SXxFxgZGiYnKCkqNTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqCg4SFhoeIiYqSk5SVlpeYmZqio6Slpqeoqaqys7S1tre4ubrCw8TFxsfIycrS09TV1tfY2dri4+Tl5ufo6ery8/T19vf4+fr/2gAMAwEAAhEDEQA/AP7+KKKQ/wAh/nnp+H5kUALXjfxk/aB+DX7P+gJ4j+L/AMQ/DngmxuH8jS7PU76Ntd8QXrYEWmeGfDlt5+u+I9UmZlWHTtF0+9u3LD91tyw+UPi5+1h4y8deLPFXwY/ZNPhV9T8GXC6X8Z/2mPHsyR/BL4A3E21J9JVpLmwj+JPxSt4p4biDwPpep2Ol6WZIn8W+INH823tbr80Ln4xeCvBPiXx9b/sheGrj9rn9v/4b/tD+Dfg98S/iF+0dYTaj4p8QWmv2/iuWXV/htey32n+HPh58LNR8Q+DNY8CHWfBaaP4Z8LPbT6nqdrrF3Z6cmqfY5TwniMU4zxiqU1alOWHjOnQdClXnCnRr5pja6lhsnwtSdWmoTxEauIn7SlJYVUasK55OKzOFP3aPLL4kqjTnzyinKUMPRg1UxE4xUm1HlgrP35Si4n6B/ED9t74833g/WPHPwn/Zg1b4ffDbSY4Jrv4zftc6nqXwh8OwWVzcRW0WqWnwu8PaJ4y+MFzZP9ohnjl13wz4TjjRZG1N9MtEa9XyHVPi38dtb8Uy+DPFP/BSb4LeDfGiR2t7c/D79m/9nfSfF2uWmial4L1T4hWOuPefEnxF46vrnwzd+DNHv9ZsvG1vpNh4fvI0iS1kF1c21rJ6H4U/Z8/al+O/gX9pD4eftELovhr4J/tQ2t54ktfB3xA8QL8Tvi98Br/xp8M9L8NeJfhh4ZOhTy/D2Xw74L8d6WfGfgnxHD4n1IQi+vLaPw9Zy3UM+lfVnhj9j74XaXq/wn8ZeK5dY+IHxO+FPwS1r4Bw/EbW5LPTdc8X+BvEVrolprMfi638P2mmWF/fXCaFbyWs8MNsNPlu9Tls0je/mY9M8XkOXU50Y0MG60XUivqVGhmTknh6FTDzqYzNKWLpqpTxKxGHxawfsIStSq4eDp83PmqONxDUnKpytRb9tOdFJ88lNKlh5U3Zw5J0+fmktYTlfb4H+CH9p/tF/CPxD8ffhx/wU3/ah1H4feGtNm1jVfEjeCf2erLT0tbbwvaeMLq6Tw9b/De/utP8jQ761vp9D1WOx1ezFxHb3VlDIy7sD4VfHD40eOfhr4p+Mvwd/wCCoHwn8Y/DrwNPokfiu/8A2sP2bfDfgHRfDo8RaRp2vaBDrnirwhr3wmbTINb0jVdNvLLWJ4dRijgv4pntrhtkB/UT4f8A7LvwT+F3wh1f4D+CvDWuaf8ACbWvDE/gu58Ial8Q/iR4ntrPwncaCfDD+HtA1DxT4t1rWPC+kx6EfsFrZeGtR0qCyQLNZpBcIky/JPiz/gkt+yTr/wAKPEHwd0Ox+Ivgvwd4jWS41Cw0b4keK9Sgu9Xsfh2/wx8GanqcHiXUNZGrReAPDLCLw5o17I2iz3Crc69YaxcRW0tvpQzvIK+IxUMXLG08LLMKH1CpVybIcY6GWc0vrKxWHWGgquNlDlVGdCtTpwkm2pKXuTPBY2EKTpKjKoqMvbKOJxdK+I05HTnzSSpLVyU05PoXov2pv2wPhFDHc/tBfslR/FHwh9ngvH+Kf7FPi6T4uwR6bcxGa31O9+EXivT/AAf8SXtpoNlwR4Ri8ZysrlbCDUI4zOfqv4FftRfAX9pTSrrU/g18SvD3i650pzB4i8MpcPpfjjwjergS6d4w8D6vHY+K/C9/E7CN7bW9JsnZsmLzEwx/P1/2M/2jvg18arf40eGPjF8R/jP4Hh8HeEfCer/BzwbrOifCjxDq2k/BT4b6dp3wksG13VtWfTtWbXfHz+NL7x/aw634L0XWNP8AF+jjUbO+t/B62urfIeo/FX4XfFyNvFv7afge9/ZB/bCu/wBr69/Zu+B3xI/Z0t9WsPi94Wt7jQ/hpcaVrvjHxRpUl3pvjv4c6P47+Ilr4I8S6x4ittV+GeuTvoty+k2/25pLenkeWZrTdTAyo1ZKlhnOtk/tfawr1qVSpUhXyLF1Z4ypHDewqyxWJwM6OHpU3CpSoVnL2bSxmIwr5a3PHWfLHFWalGMoRi4YunFU4yqc6VOnWTnKV+aUVqf0eUV+YPwv/a3+JfwP8U+EPg3+2tP4b1XSPG+qx+Gfgj+2b4Djgg+D3xl1R5XgsvDXxB0uxmv7X4N/FC5dVs4LK+1GfwZ4t1JLiDwxq6X0cmkx/p6CCAQcg8gjoR6j1B7Hv1FfG47L8Rl84xrKE6VVOWHxVGXtMNiYRdpSo1LJ3g/dq0qkYV6E7069KnUTivWoYiniItxvGUWlUpzVp05NXtJbNNaxlFuE1aUZNO4tFFFcJuFfmn+1h8c/EPjvxprH7LPwf8bP8PLPQfDsPi79rD9oGxdRJ8A/hbexSzWHh/wvdss1r/wuL4lR2txYeGLeaC6fw5or33il7S4uYdKs7r6g/as+PVp+zh8DvGPxLWwfXfFEcNp4Z+GvhGDLX/jj4p+LbqPw/wDDzwZpsADSz3fiHxTf6bYhIY5ZVgkmlSKRoxG35+eAPhJ8PPE/7MX7Rv7LFx4j8RfEj9pK51/wj40/ag1z4WeNvCnh34m6h8fvGmo+E/iBNr3h281XVJV0TTvhxPb+HrXRbfW7GLR18L+GbfQY4dXnGowTfV5BgqdCl/bWLpTlRp4mjh8NJUlVhh5Ovh6eKzWtCdqUqOXLEUVRhWkqVbH4jDxnzUqVaEvMx1Zzk8JTklJ05VKi5uV1NJOnh4NXkpVuSbm4+9GlCbjaUotfT17+zx+yt8Tf2dl/YisfAWu6X8JvH3wn1HWE0+Dwx4i0u60a1N3oUi+INf8AE2raWV0v4tTaz4i07xXHZ+LJm8Wa1eRalrGoadfWltqRHtn7Pf7MXwg/Zs8FeF/Cnw78GeFtP1PQPDFv4a1DxpZ+E/DWh+KPE0f2+61rU7vV7vQtMsEVNX8R6hqfiCfSrNLfR7TUdRuGsLG1j2Rr1fwa+EemfB3wpLoNv4i8UeNdd1jUn8Q+NPH3ji+tNS8Y+OPFM9hp+l3Gv+ILrT7LTNMW4GmaTpWk2VjpOm6dpWl6Tpen6dp9lBbWqLXrVeRi8yxU4V8HTx+Mr4Gpip4qcatWpy4nFTSjUxU6cnfnqxjBSc7ykoQlNcySj00cPTThWlRpRrKnGCcYq9OmtVTUkldRbbulpzNLTVozKiszEKqgszMQFAAySSeAAOSe1fzrf8FOv+CkN/Hdav8AAv4DeK73QE0a48vxz8R/D+q3el6hHe24jlOh+G9X026gng8h9yanewyBjIrWsTACU19jf8FTP2yn+AHw3j+GXgjUlt/if8RrK4iW5gkjM/hvwu/m21/qzKdzR3N0yvZ6eSqlXMs6t+5r+Kv4u/EWa6nn0ewuXdTI7Xc5fdJPNIdzySOcs7sxYsxJLEknOa/DfEbjKWXwnkuXVHHESivruIpytOlGVnHD05JpxnJe9VkmnGLUVZt2/wBRvoJ/RUo8bYjC+K3HGXwxOTYfESXCeUY2iqmFx1bDz5K2d42jUThXwlCpGVHAUKidOvXjUrzjKFKlze86z+2f+0LFeXAj/as+PKojvxH8XvHgUYYj7q67x0x0xx6V5Nrv7fn7T731tovhr9pT9orV9Yv547OxtbT4tfEKae5uZ3EcUUUEevF5HZ3VR8oGSDnANfEHiPWboSw6ZpkU97quoTR2tra28bTXNzczv5ccUUceXkeRjsRVXqQQcYNf0qf8Er/+CXun+D9PX46fHWytf+Emj05tclGqqRY+CdHhX7XKGExEI1IQR+Zc3Dr+45jjZcMT+Y8N4LiDiTGeypZjjaGEp2lisS8ViOSjDRtXdVJzaTajpdJydknb+/fpA8beDPgDw5DF4rgjhLOOJMdfC8P5BDh3JHiMxxr5IxbhDAucMNTqTg6tSzbco0oRlUlFP3T/AIJn/BL9rbxJ4m8OfFL9o79pD9pDUVjeHVNI+HC/F3xxc6GqSwSGJfFtveavPHqDESI4sFHkRsuJhLgAf0FftBfss/Cz9qr4Z+IvA3xCsNQ0S/8AEuh6doY+Ivg3+ytF+J+g6fpvibQ/GFtb+HvGN1pGp3ulx/8ACQ+HNH1KSJI5Yjd2NvexJHfW1pdQfiT4s/4LRfAz9nj4qaD4K0f4RXusfC46odH1X4hRarDb36xQy/ZW1jTtJa3dbmwR2WYrJe28r2xaRULhUb+jLwX4u8P+OvDGh+LPC97DqGheINLstX0y7gYNHPZX8CXNtKrAn70cikgnIJIPIr+huCcyy3BKVLh3Nq9XGZXXpTrYn21eWJjiINShWVWq/fi5R91070tLJd/8VvpJZD4s1s2yji7xT4Nw/CuC4uwdavw7gcDgMrwGV0cDGSlLBU8HliUcJiKMasJVaWMisZJTVSpe7t+M1xB8Mf2XfgJ8cvhb+3Daz+J/B3xE8daX8Kvg9+zL4V0weI/C1/8ACTRptL0HwHZ/s3+ELdrrxx4q8VppGt2Xiv4j61PHB4ng+I1ncvbeSthpGt6t7p+zL8VPHP7NPxX8MfsWfHnxPrPjbwZ450O68Q/sY/HvxV58eveN/Bmm2cV1cfA74rXd+lrO3xo8B6WPtWnalPa2knjjwmkdzLBH4i0rV4Zfuf43/Ca3+KXhDUBo50nRPipoGgeNB8H/AIkXml2+oar8MvGvijwhq/hSLxRocssUs1rMlpqssF6sH/H1Zs8TpJhAPwq8Nfsxa74t8Ka98KPjv8RPFvwP+Jfii/0/wn+yfpPxR+NelfFb4n2/7RHwcuvGXxB8L/FrRdZnfX/EVl4aknOq6v4e0l/FGlG7tvF3jvQb3wynh3XvBHh3w/8AteBrYLPcBjXjaypVKlR1cfRVqs4V3CFOhmeW4WlThOjTwdCjKpmL5sRLFUfrKxUqLhha5/KFaFbA16KpR5opRjRm24KULtzw9ao21OdWbtRVoqnL2fIpe/F/0eUV8l/sS/tE337TH7P3hjx14o0uPw18UtBv9d+HHxs8FjCXHgz4v/D7VLjw1430Wa3+9Ba3Oo2I17Qi4Au/DesaPfR5iuVNfWlfBYvC1sFicRhMRFRrYatUo1UnzR56cnFuMtpQlbmhJaSi1JaO57dKpCtTp1YO8KkIyj6NXs10a2a6NNH5s/GVR8c/+CgX7O/wUlxP4O/Zq8D6z+1r42tyPMt7rx5qN9P8M/gnp17C+YxJaTXnjvxfp0rK7RXXhoSqEnjtZl+l/Cn7I37N/gn4p23xy8L/AAj8J6V8ZINP8VaXP8T7e1mXxrrNn401eXXfEUfiXXBOLrxRJeapPcXFvc+IW1K60tLi5ttKmsra6uIZPmf9kknxf+2j/wAFHviXOC7aZ8Qvgv8AA/SnOCLfTPht8KdP1u/tFPUh9d8b398y8BXuyNozk/pPXt5ziMRg54XLaFatQo4bKMBRrUqdSdONWpjMOsxxarKDiqsZYjHVYe/zJ0owi9IpLkwkIVY1MROEZzqYmtUjKUU3FU5+xpcravFxp0obfa5tdWFYfibxBpvhPw9rXibWbhbXStB0y91XULl87YbSxt3uJ3OAT8scbEAAkngckVuV+Yf/AAVu+L03wt/ZB8W6dp919m1j4j3+n+CbMrIUlNnfzrNrDREMGBXToZlJXOPM5wDmvjc0xsMty7G4+duXCYarWs9pShFuEf8At6fLH5n6D4ecJYnjzjnhPg3CcyrcR59luVc8Vd0qOKxMIYmvbb9xhva1nfS0NWkfyp/tu/tL6z8aPil8Qfirql3I/wDbmqXem+F7Z3cx6d4Xsrm4h0a0gR+Y1+zEXEqAKDcXErHOTX5La9qzRxXV/cOS7B23NyScH1z+PXA+gr3D4va01zqUGmo58q2jG4ZyNxLZ6/jgemcYxXz7H4f1Px54v8MeAdFjabUvE+tadottHGu5jNf3MUGQANxCCQucjICk49P48x2IxGbZnOpOUq1fFYhtv4nOrVmr2Sb3k+VLpoklsf8AUbwxlOR+Gnh/hcPhKVHLspyDJadGjFKMKeGy/LcKkm9Ely0aUqlSTfvScpScm23+pP8AwSI/Y2m+OvxIl+NnjHRZNQ0Dw9qLab4Ks7uJXtLzVwAbnVHjkyJF0+N9tsSoUTuXBOwV/Ub/AMFGri5/Z3/4J8/ES88PLLZ3OqLofhjVLq1UrMmma9fJZ6iC8XzKktu7Qu3ZWOT2r5S+BXx//ZX/AOCcXhTwT8HfHGkeNrzxH4e8FeH76/PhPw9ZataW8+pWEU7vdyzapZTi+uJd9zIphJWOSLLk8H0j40f8FXP2AP2kvhN40+EHjnRPi3N4Y8YaNc6XeLL4PsLa4tWkiYW99ayvrriK7spilxbyYO2RAcEZB/fcCshyPh3GZFDOMBhc1q4OvSrSqVVGpHG1KTUlNpacs2qa1vGKVtd/8VeJ4eM3i347cL+MeN8L+M+IvDvA8VZNmmVUsHl08RhsRwpgMxpVaDwdOc+STxOHg8Xqkq9ao2/d5bfxX/Hz4gS+MdQ0nTNLMly5SOztII0YyTXV1NGqqq4BLM+1V6cnn1H+hV/wTHXxLpv7LPwp8OeKpJ5NW0PwRodncickyRyJaRN5LZJ5gVhEeeCuCOK/lC/ZG+Bn7EHxE/bC0bwT4C1f4p/ELxGs+sap4Vt/F/hjRtO8O6ZbaNbz3ktxqUtnqt3NcXNvCoEEgtfKadUJjTOR/br8G/AkHgbwvZ6fCqqRAgbaMKeFwAMDAG30rm8L8lqYOGNzGpiqGIniZKg/q1WNanFUWpS5pxXK5tyi+VN2TV3dtHt/tCvFjDcVZpwtwNhOH85yXD8P0JZtD/WDL5Zbj6zzKnGnTdLCVW6tOjCFGopVKig6tS/LHlgpS9gr5wuf2SP2db/466p+0lq/wo8H678Y9S0nwppUXjHX9F07Wr7Qj4Oub650vVfDD6lbXL+G9cuTdWcOrato72l1qcGgeHkuXZtJgc/R9FfslHEYjD+09hWq0fbUnRq+yqTp+0oylGUqU3BrmpycIuUHeMnFXWh/mbKEJ8vPCM+WSlHmipcsldKSunZq7s1qj8vfh9H/AMKB/wCCnvxe+H0QFl4D/bU+D+k/Hrw3ZIBFp9t8aPgxJpnw++J6WNumI1u/FvgrU/BfiTVnVEMuoaJd300k11qkpH6hV+ZH7dqDwp+0X/wTS+LduNl1ov7VOqfCDUJQArP4b+PHww8UeGZ7PeAGCS+K9G8GXBQnY/2TlSwQr+m2R7/kf8K9fOf32HyTHu3Pi8qhRrO926uW4ivlsZSfWUsJhsLJu2rerlLmZx4P3J4ygvhpYmUoLoo14Qr2S6JTqT6v5Kx+af8AwT8nEXxQ/wCCkOj3DN/aVr+3b4w1aWNyC66brnwp+E76RJnr5csVjceUCOEQc5NfpbX5d/s7zf8ACvP+CmH7evwuuj9ntvi34E/Z7/aX8KQMfluoIfD9/wDCLx1JbHOCbHxB4X0i41AYDI2u2BYlJEx+j+g+MvCXim71ux8NeJtA8QXfhnUn0fxFbaNrFhqdxoWrxoJJNL1eCynmk06/RGDPaXiwzqpyYxijiSSeaRqtpLF5flGJoptXlCplODlourg+aM0r8soyTd0zXLKFaWDqyhSqTp4SrWjiKkKc5Qo3xVSnB1ppONNVJtRg5uKlKSjHVpHSn2/z+h/lX84P/BfjxoYIP2efA6zMqz3fjLxPNDuwri1g0rTYnZf4tpunCE8AlsAHmv6Pee35/j7g+/8Ak5r+V/8A4ODhc23xV/Zyu23C0n8F+NrVWJGwXEWr6PIy/wB3c0cqE9MhevHP5Z4h1JU+Es0cHbmeEhK38k8ZQjJPycX/AErn9f8A0G8Dh8w+k14eUsRGMo0Y8SYukpJNfWMNwxm9Wi1faSmk0901prqfy/8AjO7a61/UZSc7ZXUE4JAXIxwSOMdOxyK+i/8AgmN4DHxI/bg8ALcWq3Vl4Te68UTLIpeNJdPj22pYZ43SOAC3y7tpIJ218weIc/2nqZI6zTn8CWI/+tX6b/8ABCnSItU/a98aTSqC9l4MtTErcnE+sRRP2PBXr0OOM9a/nngzDwxPE+V0qmq+txqNO1r0r1Fp1d4+ny3/ANu/pZ5ziOHvo9ce4rBylTqvhypgoyi2nGGOnQwNWzTT/hV5rSzs3fqj77/ar/4Jhftl/Fj42eNfifpfxM8G2+j+MtWFxoWjLFqrNpehRpHbaZYy7rZog8FsiK6oSm7cQcYr8LPHn/CZ+AdR8X+GdV1Kw1G58MarqGgXGp2URSC6ubGeS0nkgyqNt82ORRuUEYyepNf6QHittI8MfDnXPEt/HBHD4f8AC2o6m00iriMWenSTBjlTt+aMHOc89c8V/nG/HzWf7Rs9e1+VEju/E2v6prE6qfuyajdXN64zwSA8pxk8gDmvtfEvIcsyeWDr4ONZYzMauKxGJlOvUqc6TpXtGUrR5qlW6aivh5Voj+UfoAeMniF4n0OKcn4qrZZX4X4HyvhvJeH8LhMowWAdCpOOLS5q+HpQnWdLBZfGLVScneqpy1kj7G/4IbaNf6/+2J4j8WKrM3hnwtLDFcFScTa1cNZyRq/zYZ7cyMwP8K84zX99mhqy6XZh/vmFN31wB+mMf/Xr+MP/AIN3PAjXur/FTxnNApW98SaRpdtMVBPlWVldTTIpOcL5siZwcZA9Sa/tKtU8u3gQDhY1H04/p0r9L8OMK8NwtgW1Z13VrvTV+0qOzf8A27FH+fn05eIv9YPpC8XtVHUhlf1DKaet+VYPA0FOK7JVqlV225nKxYoorzz4i/Fn4afCLTdL1j4n+OPDPgPSNa1q18OaXqnirVrPRdPu9bvYLm5tdOjvL6WG3W4mt7O6mUPIiiOCRmYBa+6nOEIuc5RhCOspTkoxS2u5NpLXTVn8i4fDYjGV6eGwlCticRWly0qGHpTrVqsrN8tOlTjKc5WTdoxbsm7aHwn/AMFKMTQfsP2ERBvbv/gof+ydNaRfxyx6V4+i1fUyhI4EOlWN7cScjMUTjvg/pfX5i/tYXUPxI/bX/wCCcnwk06aHULPQPGnxW/ab8RLbyCWKPR/hx8Ob7wp4RvZGQmOS1ufE/wAQIprWQFkN3p8DIclc/pzk+h/T/GvoM0iqeV8OU2/3k8BjMVKOvuwr5pjIUb3t8cKHtFbRxnFpu55mGu8TmErNJV6VO76yp4elz+fuylytPZp7O5+Uf7fMr/s9ftBfsg/t0W6Pb+E/BnjC9/Zt/aG1CJT5OmfBP49Xem2Ol+L9YcYWPRPAHxN03wxrGrTOQtvYX1xefO1ksUnK/s7fDrSP2Wf2uNX8MeK/GPwU8BwfFq58an4VaZpOqXH/AAsv4/aHrGt3PjRda8cRrpllprar4M1LUZdI8PalqGr6zq2qi912y0r7Bp01np7fp/8AGH4VeDvjl8K/iD8HfiDpker+CviV4R13wb4ksJAN0mma9p89hNNbSfet76zMy3mnXkRSeyvre3u7eSOeGN1/DL4X+HfEPiSHVf2a/jL4b1j4g/tvfsB6fptv8KrZfF1l4An/AGqfgFD4o0TVfhD8Qh4uvo9qafY3XhrRrT4h21tdG7tta0XUrDUTnxKC3DmmGnm+RYLHYaCqZpwo5wq0vfc62R4mv7X20Y04yqTlg8RVq0anIpSjGtgvdlShUifc8DZzQy3H5zw3mmKqYTIeNsJHCV61JYW+HzjC06v9l1Z1MbVo4ShQdep+/qYipCnHD1MXNVcNVVPFUP6FPTqMn/H6/X/OK/nF/wCDiLwTd3Hwt+BHxLtYC8HhfxprWharOFP7m18QafaNa72CkANd2IUBmGScAHt+uP7H3x81r4x+Gtc0nxV4g8O+O/GfgjV9S0fxv43+HmjXel/CyLxWb+W6u/APhHUdUvZrzxXP4FsLzTtH1jxNZQLpuo38U0jLY3hl0+Liv+CnXwGb9of9jH4xeCbK1F3r9hoLeK/DKBSz/wBt+GXXVLZY8ENulSCaIhT8wcqc5xXw/EuGWecLZnRw6cpV8FKrQi7OXtqEo14QfK5RcuelyOzkr3Sk1qfrXgDn9Twh+kR4e5rnU4UaGUcVYXAZpWXPCj/ZucQqZViMSvb06NRUHhMe8RF1aVKappSnCDul/no+JEzfzSLgfaEMinIP3xn+o/Kv0e/4Id+K7Lwt+3HcaJegb/GHhC8sbMlgoFxp9zDfjqwBLKrAD5my3ABzX5oanqcCKLa8ZoL2yeS1uIpQVdJIHZJEcHBV0ZSGUjIYEE9K9D/ZO+LkHwR/ay+CnxMW8EWnaX430i21dlfCnSdSuEsb0SHnEaxzCR/QJk45r+YuGMWsu4hyzFVPdjTxlKNRtW5Y1JKnO97tOPNdq/Rrqf8AQR9I7heXHPghx3kGClHEYrF8NY6pgYU5pyr18LRjjsKqfLe/tp4eEI9G5rpqv9Az/goV48/4V/8AsS/GPWophDc33g/+wLFywUm616e306MLllJci4YKFJPPFf583x/vxDZWVmGIEcEkhUE9SpABPJycngke/av7H/8Ags58YtGsP2NPh1o66hGtr8SfFfh29huUk/dy6dpFidbWT5T88cjm2IAIyTyDjFfxI/G/xTp+sajMbK5WaEIkEZG4bj0OMjOGJx0GQM4wRX3XirjViM8wuEhJSWGwOHSSafvVpyqt9bWi6bfy0P4+/ZxcLzyHwa4j4kxNCVKWfcV5xNVJwcG6WU4TC5bThzNWbhXji3bTlfNp1P63P+Dev4fjSf2e7DxA0beZ4l8RaxrDuynJj3/ZoCCeqlI2UEAdMDNf09AYAHp7Yr8Z/wDgjd8Px4M/ZW+E1m1t9nlHg7SrqddhQtLfwtes7DpuZLhM5yT17mv2Zzxk8f598V+38N4b6pkeW0GrOng8Omv7ypR5v/Jm/O+77f5D+N2eviTxW48znndSON4nzirTk2pXpfXa0KNmm017KMEvJbCE4BPoD/Kvw/8A2sPiP+0j4q/ai8J/A1fhf4M+LnwL8SeM/Bsmo+HfGXwgvfiF8LdQ8H61qZ8O+J2X4swaPbab4O+JHgKPw9qHiNPD2pLfXjP4su0knk0PQYdSr7g/bO/aK8K/DHw5p3wz0741J8G/i/8AEa603TvAnitPBcvxB07wrqE+s6ZZ6VqHjrRYIZ4tJ8IeItYurHwjNquoNZp5+s4sbqK5hM9v8NeMrLxl8APh3B+z/wDCfQfDvhj9vX9vDV7uXxRoXgHxb4p8TfDb4b2jfbNP+JX7RumaRrTRDwf4d03R5p9fubOyh08ap4zv7HRbe/urqG1lHo0svr8R5nh8lwdeWHjCpHEZjjYVIqjhMLRi6td4pe9alToXr1o1eSLpK8PbSU6Sw4axWH4CyavxrnGV4PMa+aYXE5ZwzlGZYPExqYitWlGk87wOKk8PGEcNUU6OHxeXSxmIpYmEqdb+znXweLqfQP7HpX4+/tZftVftfQIk/wAPtB/sj9kj4AXa4e1uvDHwvv5dS+MfiXSJYybefT/EnxSeHQ0uLfcoHgJbUsssNyp/UWvJvgT8GfB37PXwf+HvwV8A2zW3hP4deGrHw9phlC/ar6SANNqes6i68Tarr2rT32t6tcHLXOp6hd3DlmkJPrNfQZ1jaWOzCrUw0ZQwVCFHBZfTlpKOAwVKGGwrmtEqtSlTVbENJc2IqVZ294/KcLSnSopVXzVqkpVq8t+avWk6lVpu7aU5OMf7kYroFfCX7af7IWp/Hy18GfFr4MeKofhR+1v8Cbi91v4F/FYwvJpzteosev8Aw2+ItpbJ9q8RfDDxzYrLpevaP5iyWM08Os2Gbi2kt7v7torlwONxGXYqni8LNRq03JWlFTpVac4uFWjWpSThVoVqblSrUZpwqU5yjJNMutRp16cqVVNxlbVPllGSacZxkrOM4ySlGSs00mj8dv2QvFvws/aK+N1xrnxAj+If7PX7Y37Pmif8I98Qv2TY/E9v4c8D+FHu9Sm1DxP8RfAfh3SbO1tfiH4A+Kl7fWN3P4smu9atZ47bSopY9L1bzLq++t/h3+1hoHxe+LPxU8FaRp2mD4PfDuW38F3fxa1LVdOtPD/ib4nXkOnzX/gLRFvr21nv7/RrW+lj1QWtheWgugtn9ujvElszJ+1j+xL8Mv2pY/DniyfU/EHwq+PPw3ke++EX7Qnw3uho/wASPh/qIExS2F2mLbxN4SvJZ5DrXgzxFHe6HqcUkhMFvd+VdxfkX+0bZ/Ffwd4csvh7/wAFEvhNr914a0HWdd1zwz+35+yH8PLfxZ4Ol1jxB4YuvBd/4w/aE+Bp0LVrnwX4jOgXluq+J4dN1rR9O1q1gufD2q6TJZWctz14vJaeaxeL4Thh6WMlUlicZwzWqxpV8RWcVFwyrE124YzDS+KGGbWYU+Snh1GtShLEz+ryLP8AL8RiVgvEDE5hUwqweGyrKeJaUJ4qHDuFp4mNeWKq5bh3RqVq6tKkp+1lQgsVjMZKhiMXKlBeG/tGf8EGfhF8R/H3ib4nfDb4o+MLfw74/wBav/FFnYeHI/DOp+HrQaxdy3csWiX0EDrcaf50kht3EsqhSU3EKCPnBf8Ag3r0RrmGT/haXxNUxOrKy6Z4fyrKQQyt9mADKwyMcZ7g9P2Q+BHxF+KY1O51z9k/4i/A79oD9jz4f/B3xLp/w1+G/wAKfE+i+IfFct/4P8F+G7D4ceEte0q8W28V+HviBqniiTW7rxXcXGqtpr6ZDbxahpdt4ivfNT6Kuv2vviN8OfGXwR+F/wAYf2er4eNPifpXhS98Q674J1LyfAvh3UPFfiKx0BdB0jUfFkGmjxL4g8MLfDVPF+hWd/Hqdlp8DzaLb68ZbdJfyyvwlw5Qr1o5pw7Uy3FxrSjXp4nCYiH76dSMXKDV2o1KknKHNGnJRi3KMFq/6opePn0h44TCYLhbxhlxNlVPLKVXB08LnWVrG4bLsPg5VvquPwuPo0KkcXgMHSpxxsac8TS9tUhRo4jETk0vif47f8Eurn9pf4CfBD4beP8A4y/EyA/AzwzJ4f0maystCeXxGzRW8Fvqutpc2cgGoW1nbJZobVoojDksrOSa/MG7/wCDerQLjUI5W+J3xKmiiuo5Akmm+HwJVSVXKufs2QGUYYgcA+or+hfRP+Cgng7xnBbP4U+H3i7STZftL+A/2f8AX4vEWk2GoGSLxo+tLbeJNMuNB8SvYRadLFpK3aXz3moSWlpcW8tzo8xuY1TE/a8+On7WPwz+PHw48D/AT4MzfEDwVq3hrTvGGv3tp4J8T65/ak+l+PdB0zxJ4CHivT7aXwv4N1rW/B99qN14b1TxTeaVpVrd2kt7f3jW1sbW50xeR8J4vmzGpl8cbUi8PRlUp0q1aq7JUaNoqXvKKpqLstLWet0/J4Z8VvpI8Oxo8DYLjXEcKYGrDO8zoZdj8xyjLcupuc/7TzSXtfZSpQq4qeO+swTmlUVZODjCN4/S37Kvwu/4VF8M9A8LTkxQaBo2m6VFNNsjJttLsYrOOSUhUjUmOFWcjCg54Aryr4i/t9/C7R/jLrX7LXh+9vNH+PV7Z3Fp4NHizR5Lfwpq+sar4bs9X8G3Gl3aXsJ16y8S31+dN0vyJ7GGa60XxAbu7srXTlmuvnP44W3xtu9V+Plr+1l8evhV8Df2P/EnhbWNF8M6dr3jbRvCviy21CPVvD/iDwZr+l6n4Xg8O+JJIke21Pw54r0C98YSza1F5dtY2OoWt/KteL/s/wDjT4teOfCfg7wX+w18K28XeJfD3geb4a6t/wAFE/2hvBes+DvAkPgk+Ib3WIdJ+Fui6zBN40+LlpoNzcQP4fsbP7J4MFxp0EN9qVoplFt9tl2TZ9m0IPB4T+xsnoS5MTnObpYbCRp0pypTpUZucW6lSmo1sNKi8RiaiTjHCOXLf8Rxb4KyH67mfEWc0OM+I8dRp4jAZFw1iKv1fC43H4PD5hh8bmeYYnBuli44HFfWMtznJ4UMPFVZU6lDNKlPnitu58WeJ/gFafD74k/tW+GNL+OP/BQfxVf+MNA/Zg+DngpNPb4n3Ph7xUtjO/g/4lX3g/Uv+EM1rwl4Q1OGfW5vFd9bDw34P01ZbixvptRguL+vvb9kT9lvxP8AC/UfGPx6+P8A4isfiH+1f8Z4bKT4heKLGNj4a+H3hm223GjfBj4Vx3ES3Vh4B8LTtJLNczk6j4p1x7jWtSZIRpenab0P7Mf7Gngf9nfUPEXxD1jxD4h+Mn7Q3xBgt0+Jvx9+IcqXnjDxGsDNJFomgWMR/snwJ4KspHI0/wAJeF7ezsdscM+qS6pqCG9b7Er25VsvyjL5ZJkMqtalWUP7VzrER5cbnE6fI400nedHAQnTjNQnL6xi5wp1sV7NQoYXDfBZ5nWZ8VZtPOs4jhcM06iy3Jsupuhk+R4apVqVlhMtwilKnh6MJ1qrhSp+5TdSo4udSdWtUKKKK8c4gooooAKZJHHLG8UqJJFIjRyRyKHR0cFWR1YFWVlJDKQQQSCMUUUbbAfAPxe/4Jg/sZfF7xHceOm+Fn/CqviZcMZpPih8BNf1r4K+Op7ou0ovdS1TwBd6Na65exytvju9fsNVuIyFEciKAK8pj/YF/au8ElY/g3/wVF/aO03Tosi30j47eBvht+0LbQIpzFENY1S18F+MJ1QEq733ie8lkTaPMXYpBRXu0eI86pU4YeWOliqEOWMKGYUcNmdGEVtGFPMaOKhGK6KMUl0SOGpgMI3KaoqnNu7lRlOhJt2TbdGVNtvq99+7J4f2b/8AgqBEBY/8N+/Af7IJjMb8fsVWC6lJLhk/tF4E+McdqNSYHzHdZNpkJ/eYq1/wwx+1r4wYp8Xf+Cnfx7vbFv8AW6Z8Dfht8MvgRFKrcSRtq0cHj7xRCjIWVTZa/aSxHa6S7lBoor0cVn+YYdU3h6eU4aTXN7TDcP5Dh6qa5VeNWjlsKsHZvWE1uzGOFpVGvazxNVJpWq43GVY67+7UryjrZX01tqekfDT/AIJlfsh/D7xBa+Nte8Ban8cfiNaSi5t/iL+0V4p1341+KLS8x817pS+OLvU9C0G9dtzNeaDoumXTbiHnZQoH31DDFbxRwQRRwQQosUMMKLFFFGihUjjjQKiIigKqKAqqAAABRRXz2NzHH5lUVXH43E4ycU4weIrVKqpxbvy04zk404315acYxXRHfSoUaEeWjSp0o9VCKjfzk0ryfm22SUUUVxGoUUUUAf/Z"/>
 
                          <h4>  e-Arşiv Fatura </h4>
                         <td style="width:100px" align="center"> 
                         <img   style="width:120px" alt="E-Fatura Logo" src="data:image/png;base64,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"/>
                         
                           
                            </td>
                          
                        </td> 
                              <td  align="right" style="vertical-align:top;width:230px">
                                		<div id="qrcode"/>
											<div id="qrvalue" style="display: none">
{"VKNTCKN":"<xsl:value-of select="n1:Invoice/cac:AccountingSupplierParty/cac:Party/cac:PartyIdentification/cbc:ID[@schemeID='TCKN' or @schemeID='VKN']"/>",
"AVKNTCKN":"<xsl:value-of select="n1:Invoice/cac:AccountingCustomerParty/cac:Party/cac:PartyIdentification/cbc:ID[@schemeID='TCKN' or @schemeID='VKN']"/>",
"senaryo":"<xsl:value-of select="n1:Invoice/cbc:ProfileID"/>",
"tip":"<xsl:value-of select="n1:Invoice/cbc:InvoiceTypeCode"/>",
"tarih":"<xsl:value-of select="n1:Invoice/cbc:IssueDate"/>",
"no":"<xsl:value-of select="n1:Invoice/cbc:ID"/>",
"ETTN":"<xsl:value-of select="n1:Invoice/cbc:UUID"/>",
"parabirimi":"<xsl:value-of select="n1:Invoice/cbc:DocumentCurrencyCode"/>",
"malhizmettoplam":"<xsl:value-of select="format-number(n1:Invoice/cac:LegalMonetaryTotal/cbc:LineExtensionAmount, '###.##0,00', 'european')"/>",
												<xsl:for-each select="//n1:Invoice/cac:TaxTotal/cac:TaxSubtotal[cac:TaxCategory/cac:TaxScheme/cbc:TaxTypeCode='0015']">"kdvmatrah(<xsl:value-of select="cbc:Percent"/>)":"<xsl:value-of select="format-number(cbc:TaxableAmount, '###.##0,00', 'european')"/>",
												</xsl:for-each>
												<xsl:for-each select="n1:Invoice/cac:TaxTotal/cac:TaxSubtotal">"hesaplanankdv(<xsl:value-of select="cbc:Percent"/>)":"<xsl:value-of select="format-number(cbc:TaxAmount, '###.##0,00', 'european')"/>",
												</xsl:for-each>"vergidahil":"<xsl:value-of select="format-number(n1:Invoice/cac:LegalMonetaryTotal/cbc:TaxInclusiveAmount, '###.##0,00', 'european')"/>",
"odenecek":"<xsl:value-of select="format-number(n1:Invoice/cac:LegalMonetaryTotal/cbc:PayableAmount, '###.##0,00', 'european')"/>"}
											</div>
											<script type="text/javascript">
										var qrcode = new QRCode(document.getElementById("qrcode"), {
										width : 120,
										height : 120,
										correctLevel : QRCode.CorrectLevel.M
										});

										function makeCode (msg) {		
										var elText = document.getElementById("text");

										qrcode.makeCode(msg);
										}

										makeCode(document.getElementById("qrvalue").innerHTML);
											</script>
                              </td>
                            </tr>
                            <tr>
                              <td colspan="2">
                                
                              </td>
                            </tr>
                          </table>
                        </td> 
                      </tr> 
                      <tr>
                        <td align="right" style="padding-left:0px">
                          
                          <table cellpadding="0" cellspacing="0" style="color:#0D4BA2">
                          
                           <tr>
                              <td>

                                Hizmet Numarası
                              :
                                <xsl:value-of select="n1:Invoice/cac:DespatchDocumentReference/cbc:ID"/>
                              </td>
                            </tr>
                             
                             
                            <tr>
                              <td>

                                Fatura No
                             : 
                                <xsl:value-of select="n1:Invoice/cbc:ID"/>
                              </td>
                            </tr>
                            
                            <tr>
                              <td>
                                Düzenleme Tarihi
                              :
                                <xsl:for-each select="n1:Invoice/cbc:IssueDate">
                                  <xsl:value-of select="substring(.,9,2)"/>.<xsl:value-of select="substring(.,6,2)"/>.<xsl:value-of select="substring(.,1,4)"/>
                               <xsl:text>&#160;</xsl:text> </xsl:for-each>
                                  <xsl:for-each select="n1:Invoice/cbc:IssueTime">
                                  <xsl:value-of select="substring(//n1:Invoice/cbc:IssueTime,1,5)"/>
                                </xsl:for-each>
                              </td>
                            </tr>
                           
                            <tr>
                              <td>
                                ETTN
                            :
                                <xsl:value-of select="n1:Invoice/cbc:UUID"/>
                              </td>
                            </tr>
                               <tr>
                              <td>
                                Özelleştirme No
                              :
															<xsl:value-of select="//n1:Invoice/cbc:CustomizationID"/>
                              </td>
                            </tr>
                               <tr>
                              <td>
                                Senaryo 
                              :
															<xsl:value-of select="//n1:Invoice/cbc:ProfileID"/>
                              </td>
                            
                            </tr><tr>
                              <td>
                                Fatura Tipi 
                              :
															<xsl:value-of select="//n1:Invoice/cbc:InvoiceTypeCode"/>
                              </td>
                            </tr>
                             
                          </table>
                        </td>
                      </tr>
                    </table> 
                  </td>   
                </tr>
              </table>
            </td>
          </tr>
          <tr class="containerTr">
            <td  style="padding-left:10px;padding-top:10px;width:860px;">
              <div style=";width:860px; ">
                
                    <img style="width:860px; z-index:-1;position:absolute;border-radius:25px; " 
                    src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAA88AAAAkBAMAAABFzhUsAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAADUExURfzENwyPACsAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAYdEVYdFNvZnR3YXJlAFBhaW50Lk5FVCA1LjEuOWxu2j4AAAC2ZVhJZklJKgAIAAAABQAaAQUAAQAAAEoAAAAbAQUAAQAAAFIAAAAoAQMAAQAAAAIAAAAxAQIAEAAAAFoAAABphwQAAQAAAGoAAAAAAAAAYAAAAAEAAABgAAAAAQAAAFBhaW50Lk5FVCA1LjEuOQADAACQBwAEAAAAMDIzMAGgAwABAAAAAQAAAAWgBAABAAAAlAAAAAAAAAACAAEAAgAEAAAAUjk4AAIABwAEAAAAMDEwMAAAAABMz8BIJY/XoAAAAChJREFUeNrtwTEBAAAAwqD1T20Hb6AAAAAAAAAAAAAAAAAAAAAAAH4DRMQAAdjYRG0AAAAASUVORK5CYII="/>
              <table   cellpadding="0" cellspacing="0" style="width:780px;">
                <tr>
                  <td align="left" style="padding:4px;width:730px;">
                     <span style="padding-left:6px;font-weight:bold;font-size:17px;color:#0D4BA2">
                  FATURA DETAYLARI
                  </span>
                  </td>
                </tr>
              </table>
              </div>
            </td>
          </tr>
 
          <tr  >
            <td align="center" style="padding-top:5px;padding-left:10px" >
              <div  style="width:840px;border:2px solid #0D4BA2;border-radius:25px">
              <table width="840" align="center" style="color:#0D4BA2;font-weight:bold" cellpadding="0" cellspacing="0">
              
                      <tr><td colspan="7" style="height:4px"></td></tr> 
                      <tr class="tr_baslik" >
                        <td  align="center" style="width:4%;" >
                          <span>Sıra No</span>
                        </td> 
                         <td   style="padding:3px;width:15%;border-left:2px solid #0D4BA2;" >
                          <span>Ürün Hizmet Adı</span>
                        </td> 
                        <td  align="center" style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                          <span>Miktar</span>
                        </td> 
                         <td align="center"  style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                          <span>Birim Fiyat</span>
                        </td> 
                         <td  align="center" style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                          <span>KDV Oranı</span>
                        </td> 
                         <td  align="center" style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                          <span>KDV Tutarı</span>
                        </td> 
                         <td  align="center" style="padding:3px;width:11%;border-left:2px solid #0D4BA2; " >
                          <span>Ürün Hizmet Tutarı</span>
                        </td> 
                      </tr>
                      <xsl:for-each select="n1:Invoice/cac:InvoiceLine">
                  <xsl:variable name="linePosition" select="position()"></xsl:variable>
                  <xsl:variable name="tempPosition" select="($index - 1) * $linePerPage"></xsl:variable>
                  <xsl:variable name="tempPosition2" select="$index * $linePerPage"></xsl:variable>
                  <xsl:if test="$linePosition &gt; $tempPosition">
                    <xsl:if test="$linePosition &lt;= $tempPosition2">
                      <tr><td colspan="7" style="height:4px"></td></tr>
                        <tr >
                        <td  align="center" style="width:4%;" >
                         
                                <xsl:value-of select="./cbc:ID"/>
                        </td> 
                         <td   style="padding:3px;width:15%;border-left:2px solid #0D4BA2;" >
                         
                                <xsl:value-of select="./cac:Item/cbc:Name"/>
                        </td> 
                        <td  align="center" style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                         <xsl:value-of select="format-number(./cbc:InvoicedQuantity, '###.###,00', 'european')"/>

                                <xsl:text> </xsl:text>
                                <xsl:text> </xsl:text>

                                <xsl:if test="./cbc:InvoicedQuantity/@unitCode">
                                  <xsl:for-each select="./cbc:InvoicedQuantity">
                                    <xsl:text/>
                                    <xsl:choose>
                                      <xsl:when test="@unitCode  = '26'">
                                        <xsl:text>Ton</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'BX'">
                                        <xsl:text>Kutu</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'C62'">
                                        <xsl:text>Adet</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'EA'">
                                        <xsl:text>Adet</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'KGM'">
                                        <xsl:text>KG</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'KJO'">
                                        <xsl:text>kJ</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'GRM'">
                                        <xsl:text>G</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MGM'">
                                        <xsl:text>MG</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'NT'">
                                        <xsl:text>Net Ton</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'GT'">
                                        <xsl:text>GT</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MTR'">
                                        <xsl:text>M</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MMT'">
                                        <xsl:text>MM</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'KTM'">
                                        <xsl:text>KM</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MLT'">
                                        <xsl:text>ML</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MIL'">
                                        <xsl:text>MIL</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MMQ'">
                                        <xsl:text>MM3</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'CLT'">
                                        <xsl:text>CL</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'CMK'">
                                        <xsl:text>CM2</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'CMQ'">
                                        <xsl:text>CM3</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'CMT'">
                                        <xsl:text>CM</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MTK'">
                                        <xsl:text>M2</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MTQ'">
                                        <xsl:text>M3</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'DAY'">
                                        <xsl:text>Gün</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'MON'">
                                        <xsl:text>Ay</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'PA'">
                                        <xsl:text>Paket</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'KWH'">
                                        <xsl:text>KWH</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'CT'">
                                        <xsl:text>Karton</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'TNE'">
                                        <xsl:text>Ton</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'CS'">
                                        <xsl:text>CS</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'BO'">
                                        <xsl:text>Şişe</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'PK'">
                                        <xsl:text>Paket</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = '15'">
                                        <xsl:text>Paket</xsl:text>
                                      </xsl:when>
                                      <xsl:when test="@unitCode  = 'PK'">
                                        <xsl:text>Stick</xsl:text>
                                      </xsl:when>
                                      <xsl:otherwise>
                                        <xsl:value-of select="@unitCode"/>
                                      </xsl:otherwise>
                                    </xsl:choose>
                                  </xsl:for-each>
                                </xsl:if>

                        </td> 
                         <td align="center"  style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                         
                                <xsl:value-of select="format-number(./cac:Price/cbc:PriceAmount, '###.##0,00', 'european')"/>
                                <xsl:if test="./cac:Price/cbc:PriceAmount/@currencyID">
                                  <xsl:if test='./cac:Price/cbc:PriceAmount/@currencyID = "TRY" '>
                                    <xsl:text>&#160;TL</xsl:text>
                                  </xsl:if>
                                  <xsl:if test='./cac:Price/cbc:PriceAmount/@currencyID != "TRY"'>
                                    <xsl:text>&#160;</xsl:text><xsl:value-of select="./cac:Price/cbc:PriceAmount/@currencyID"/>
                                  </xsl:if>
                                </xsl:if>
                        </td> 
                         <td  align="center" style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                         <xsl:for-each select="./cac:TaxTotal">
                                    <xsl:for-each select="cac:TaxSubtotal/cac:TaxCategory/cac:TaxScheme">
                                      <xsl:if test="cbc:TaxTypeCode='0015' ">
                                        <xsl:if test="../../cbc:Percent">
                                          %      <xsl:value-of select="format-number(../../cbc:Percent, '###.##0,00', 'european')"/>
                                        </xsl:if>
                                      </xsl:if>
                                    </xsl:for-each>
                                  </xsl:for-each>
                        </td> 
                         <td  align="center" style="padding:3px;width:6%;border-left:2px solid #0D4BA2;" >
                         	<xsl:text>&#160;</xsl:text>
				<xsl:for-each
						select="./cac:TaxTotal/cac:TaxSubtotal/cac:TaxCategory/cac:TaxScheme">
					<xsl:if test="cbc:TaxTypeCode='0015' ">
						<xsl:text> </xsl:text>
						<xsl:value-of
								select="format-number(../../cbc:TaxAmount, '###.##0,00', 'european')"/>
						<xsl:if test="../../cbc:TaxAmount/@currencyID">
							<xsl:text> </xsl:text>
							<xsl:if test="../../cbc:TaxAmount/@currencyID = 'TRL' or ../../cbc:TaxAmount/@currencyID = 'TRY'">
								<xsl:text> TL</xsl:text>
							</xsl:if>
							<xsl:if test="../../cbc:TaxAmount/@currencyID != 'TRL' and ../../cbc:TaxAmount/@currencyID != 'TRY'">
									<xsl:text> </xsl:text><xsl:value-of select="../../cbc:TaxAmount/@currencyID"/>
							</xsl:if>
						</xsl:if>
					</xsl:if>
				</xsl:for-each>
                        </td> 
                         <td  align="center" style="padding:3px;width:11%;border-left:2px solid #0D4BA2; " >
                         <!--  <xsl:value-of select="format-number(./cbc:LineExtensionAmount, '###.##0,00', 'european')"/>
                             -->
							 
                               <xsl:value-of select="format-number(./cbc:InvoicedQuantity * ./cac:Price/cbc:PriceAmount, '###.###,00', 'european')"/>

                             <xsl:if test="./cbc:LineExtensionAmount/@currencyID">
                                  <xsl:if test="./cbc:LineExtensionAmount/@currencyID = 'TRY' ">
                                    <xsl:text>&#160;TL</xsl:text>
                                  </xsl:if>
                                  <xsl:if test="./cbc:LineExtensionAmount/@currencyID != 'TRY' ">
                                     <xsl:text>&#160;</xsl:text><xsl:value-of select="./cbc:LineExtensionAmount/@currencyID"/>
                                  </xsl:if>
                                </xsl:if>
                        </td> 
                      </tr>
                     </xsl:if>
                  </xsl:if>
                </xsl:for-each>
                      <tr><td colspan="7" style="height:4px"></td></tr>
              </table>
            </div>
            </td>
          </tr> 
            
            <tr class="containerTr">
              <td style="padding-top:10px;padding-left:10px">
                <table>
                   <tr>
            <td  style="padding-bottom:5px">
              <div >
                 <img style="width:410px;height:30px; z-index:-1;position:absolute;border-radius:25px; " 
                    src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAA88AAAAkBAMAAABFzhUsAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAADUExURfzENwyPACsAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAYdEVYdFNvZnR3YXJlAFBhaW50Lk5FVCA1LjEuOWxu2j4AAAC2ZVhJZklJKgAIAAAABQAaAQUAAQAAAEoAAAAbAQUAAQAAAFIAAAAoAQMAAQAAAAIAAAAxAQIAEAAAAFoAAABphwQAAQAAAGoAAAAAAAAAYAAAAAEAAABgAAAAAQAAAFBhaW50Lk5FVCA1LjEuOQADAACQBwAEAAAAMDIzMAGgAwABAAAAAQAAAAWgBAABAAAAlAAAAAAAAAACAAEAAgAEAAAAUjk4AAIABwAEAAAAMDEwMAAAAABMz8BIJY/XoAAAAChJREFUeNrtwTEBAAAAwqD1T20Hb6AAAAAAAAAAAAAAAAAAAAAAAH4DRMQAAdjYRG0AAAAASUVORK5CYII="/>
            
              <table style="width:410px"  cellpadding="0" cellspacing="0">
                <tr>
                  <td align="left" style="padding:4px;">
                     <span style="padding-left:6px;font-weight:bold;font-size:17px;color:#0D4BA2">
                 VERGİ DETAYINIZ
                  </span>
                  </td>
                </tr>
              </table>
              </div>
            </td>
            <td style="width:50px">
              
            </td>
            <td  style="padding-bottom:5px">
              <div  >
                 <img style="width:410px;height:30px; z-index:-1;position:absolute;border-radius:25px; " 
                    src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAA88AAAAkBAMAAABFzhUsAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAADUExURfzENwyPACsAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAYdEVYdFNvZnR3YXJlAFBhaW50Lk5FVCA1LjEuOWxu2j4AAAC2ZVhJZklJKgAIAAAABQAaAQUAAQAAAEoAAAAbAQUAAQAAAFIAAAAoAQMAAQAAAAIAAAAxAQIAEAAAAFoAAABphwQAAQAAAGoAAAAAAAAAYAAAAAEAAABgAAAAAQAAAFBhaW50Lk5FVCA1LjEuOQADAACQBwAEAAAAMDIzMAGgAwABAAAAAQAAAAWgBAABAAAAlAAAAAAAAAACAAEAAgAEAAAAUjk4AAIABwAEAAAAMDEwMAAAAABMz8BIJY/XoAAAAChJREFUeNrtwTEBAAAAwqD1T20Hb6AAAAAAAAAAAAAAAAAAAAAAAH4DRMQAAdjYRG0AAAAASUVORK5CYII="/>
            
              <table style="width:410px"  cellpadding="0" cellspacing="0">
                <tr>
                  <td align="left" style="padding:4px;">
                     <span style="padding-left:6px;font-weight:bold;font-size:17px;color:#0D4BA2">
                 ÖDEME KANALLARI
                  </span>
                  </td>
                </tr>
              </table>
              </div>
            </td>
          </tr>
          <tr>
            <td  style=" border:2px solid #0D4BA2;border-radius:25px;padding:5px">
              <div   >
								<table  cellpadding="0" cellspacing="0" style=" border-collapse: collapse;">
									<tr>
										<th align="left" style=" padding:2px; ;border-none">
											Mal Hizmet Toplam Tutarı
										</th>
										<th>:</th>
										<th  align="left" style=" padding:2px;border-left:none;">
											<xsl:for-each select="n1:Invoice/cac:LegalMonetaryTotal/cbc:LineExtensionAmount">
												<xsl:call-template name="currencyText"/>
											</xsl:for-each>
										</th>
									</tr>


									<tr>
										<th align="left" style="padding:2px;border-right:none;">
											Toplam İndirim
										</th>
										<th>:</th>
										<th align="left" style="padding:2px;border-left:none;">
											<xsl:for-each select="n1:Invoice/cac:LegalMonetaryTotal/cbc:AllowanceTotalAmount">
												<xsl:call-template name="currencyText"/>
											</xsl:for-each>
										</th>
									</tr>
<tr>
										<th align="left" style=" padding:2px; ;border-none">
											Vergi Hariç Tutar
										</th>
										<th>:</th>
										<th  align="left" style=" padding:2px;border-left:none;">
											<xsl:for-each select="n1:Invoice/cac:LegalMonetaryTotal/cbc:LineExtensionAmount">
												<xsl:call-template name="currencyText"/>
											</xsl:for-each>
										</th>
									</tr>
									<xsl:for-each select="n1:Invoice/cac:TaxTotal/cac:TaxSubtotal">
										<tr>
											<th align="left" style="padding:2px;border-right:none;">
											Hesaplanan	<xsl:value-of select="cac:TaxCategory/cac:TaxScheme/cbc:Name"/>
												<xsl:if test="cbc:Percent != ''">
													(%<xsl:value-of select="cbc:Percent"/>)
												</xsl:if>
											</th>
										<th>:</th>
											<th align="left"  style="padding:2px;border-left:none;">
												<xsl:for-each select="cbc:TaxAmount">
													<xsl:call-template name="currencyText" />
												</xsl:for-each>
											</th>
										</tr>
									</xsl:for-each>

									 

									<xsl:for-each select="n1:Invoice/cac:WithholdingTaxTotal/cac:TaxSubtotal">
										<tr>
											<th align="left" style="padding:2px;border-right:none;">
												Hesaplanan KDV Tevkifat <xsl:if test="cbc:Percent != ''">
													(%<xsl:value-of select="cbc:Percent"/>)
												</xsl:if>
											</th>
										<th>:</th>
											<th align="left"  style="padding:2px;border-left:none;">
												<xsl:for-each select="cbc:TaxAmount">
													<xsl:call-template name="currencyText" />
												</xsl:for-each>
											</th>
										</tr>
										 
									</xsl:for-each>

									<xsl:if test = "n1:Invoice/cac:InvoiceLine[cac:WithholdingTaxTotal/cac:TaxSubtotal/cac:TaxCategory/cac:TaxScheme]">
										<tr>
											<th align="left" style="padding:2px;border-right:none;">Tevkifata Tabi İşlem Tutarı</th>
										
										<th>:</th>
										<th align="left"  style="padding:2px;border-left:none;">
												<xsl:if test="n1:Invoice/cac:InvoiceLine[cac:WithholdingTaxTotal/cac:TaxSubtotal/cac:TaxCategory/cac:TaxScheme]">
													<xsl:value-of select="format-number(sum(n1:Invoice/cac:InvoiceLine[cac:WithholdingTaxTotal/cac:TaxSubtotal/cac:TaxCategory/cac:TaxScheme]/cbc:LineExtensionAmount), '###.##0,0000', 'european')"/>
												</xsl:if>
												<xsl:if test="n1:Invoice/cbc:DocumentCurrencyCode = 'TRY'">
													<xsl:text>TL</xsl:text>
												</xsl:if>
												<xsl:if test="n1:Invoice/cbc:DocumentCurrencyCode != 'TRY'">
													<xsl:value-of select="n1:Invoice/cbc:DocumentCurrencyCode"/>
												</xsl:if>
											</th>
										</tr>
										<tr>
											<th align="left" style="padding:2px;border-right:none;">Tevkifata Tabi İşlem Üzerinden Hes. KDV</th>
										
										<th>:</th>
										<th  align="left"  style="padding:2px;border-left:none;"> 
												<xsl:if test="n1:Invoice/cac:InvoiceLine[cac:WithholdingTaxTotal/cac:TaxSubtotal/cac:TaxCategory/cac:TaxScheme]">
													<xsl:value-of
													  select="format-number(sum(n1:Invoice/cac:WithholdingTaxTotal/cac:TaxSubtotal[cac:TaxCategory/cac:TaxScheme]/cbc:TaxableAmount), '###.##0,0000', 'european')"/>
												</xsl:if>
												<xsl:if test="n1:Invoice/cbc:DocumentCurrencyCode = 'TRY'">
													<xsl:text>TL</xsl:text>
												</xsl:if>
												<xsl:if test="n1:Invoice/cbc:DocumentCurrencyCode != 'TRY'">
													<xsl:value-of select="n1:Invoice/cbc:DocumentCurrencyCode"/>
												</xsl:if>
											</th>
										</tr>
									</xsl:if>

									<tr>
										<th align="left" style="padding:2px;border-right:none;">Vergiler Dahil Toplam Tutar</th>
										
										<th>:</th>
										<th align="left"  style="padding:2px;border-left:none;">
											<xsl:for-each select="n1:Invoice/cac:LegalMonetaryTotal/cbc:TaxInclusiveAmount">
												<xsl:call-template name="currencyText"/>
											</xsl:for-each>
										</th>
									</tr>

								

									<tr>
										<th align="left" style="padding:2px;border-right:none;">
											Ödenecek Tutar
										</th>
									
										<th>:</th>
										<th align="left" style="padding:2px;border-left:none;">

											<xsl:for-each select="n1:Invoice/cac:LegalMonetaryTotal/cbc:PayableAmount">
												<xsl:call-template name="currencyText"/>
											</xsl:for-each>

										</th>
									</tr>

								
									<xsl:if test="n1:Invoice/cac:LegalMonetaryTotal/cbc:LineExtensionAmount/@currencyID != 'TRY'">
										<tr>
											<th align="left" style="padding:2px;border-right:none;">Mal Hizmet Toplam Tutarı (TL)</th>
											
										<th>:</th>
										<th align="left"  style="padding:2px;border-left:none;">
												<xsl:value-of select="format-number(n1:Invoice/cac:LegalMonetaryTotal/cbc:LineExtensionAmount * //n1:Invoice/cac:PricingExchangeRate/cbc:CalculationRate, '###.##0,0000', 'european')"/> TL
											</th>
										</tr>
											<tr>
										<th align="left"  style="padding:2px;border-right:none;">
											Toplam İndirim
										</th>
									
										<th>:</th>
										<th align="left"  style="padding:2px;border-left:none;">
												<xsl:value-of select="format-number(n1:Invoice/cac:LegalMonetaryTotal/cbc:AllowanceTotalAmount * //n1:Invoice/cac:PricingExchangeRate/cbc:CalculationRate, '###.##0,0000', 'european')"/> TL
										
										</th>
									</tr>
									</xsl:if>
									<xsl:for-each select="n1:Invoice/cac:TaxTotal/cac:TaxSubtotal">
										<xsl:if test="//n1:Invoice/cbc:DocumentCurrencyCode != 'TRY'">
											<tr>
												<th align="left"  style="padding:2px;border-right:none;">
													Hesaplanan <xsl:value-of select="cac:TaxCategory/cac:TaxScheme/cbc:Name"/>
													<xsl:if test="cbc:Percent != ''">
														(<xsl:value-of select="cbc:Percent"/>) (TL)
													</xsl:if>
												</th>
											
										<th>:</th>
										<th  align="left"  style="padding:2px;border-left:none;">
													<xsl:value-of select="format-number(cbc:TaxAmount * //n1:Invoice/cac:PricingExchangeRate/cbc:CalculationRate, '###.##0,0000', 'european')"/> TL
												</th>
											</tr>
										</xsl:if>
									</xsl:for-each>
									<xsl:for-each select="n1:Invoice/cac:WithholdingTaxTotal/cac:TaxSubtotal">
										 
										<xsl:if test="n1:Invoice/cbc:DocumentCurrencyCode != 'TRY'">
											<tr>
												<th align="left"  style="padding:2px;border-right:none;">
													Hesaplanan KDV Tevkifat <xsl:if test="cbc:Percent != ''">
														(%<xsl:value-of select="cbc:Percent"/>) TL
													</xsl:if>
												</th>
											
										<th>:</th>
										<th  align="left"  style="padding:2px;border-left:none;">
													<xsl:value-of select="format-number(cbc:TaxAmount * //n1:Invoice/cac:PricingExchangeRate/cbc:CalculationRate, '###.##0,0000', 'european')"/> TL
												</th>
											</tr>
										</xsl:if>
									</xsl:for-each>
	<xsl:if test="//n1:Invoice/cac:LegalMonetaryTotal/cbc:LineExtensionAmount/@currencyID != 'TRY'">
										<tr>
											<th align="left"  style="padding:2px;border-right:none;">Vergiler Dahil Toplam Tutar(TL)</th>
											<th align="left"   style="padding:2px;border-left:none;">
												<xsl:value-of select="format-number(//n1:Invoice/cac:LegalMonetaryTotal/cbc:TaxInclusiveAmount * //n1:Invoice/cac:PricingExchangeRate/cbc:CalculationRate, '###.##0,0000', 'european')"/> TL
											</th>
										</tr>
									</xsl:if>
										<xsl:if test="//n1:Invoice/cac:LegalMonetaryTotal/cbc:LineExtensionAmount/@currencyID != 'TRY'">
										<tr>
											<th align="left"  style="padding:2px;border-right:none;">
												Ödenecek Tutar (TL)
											</th>
										
										<th>:</th>
										<th align="left"  style="padding:2px;border-left:none;">

												<xsl:value-of select="format-number(//n1:Invoice/cac:LegalMonetaryTotal/cbc:PayableAmount * //n1:Invoice/cac:PricingExchangeRate/cbc:CalculationRate, '###.##0,0000', 'european')"/> TL

											</th>
										</tr>
									</xsl:if>
								</table>
								</div>
						
            </td>
            <td>
              
            </td>
            <td align="left"  style="vertical-align:top;border:2px solid #0D4BA2;border-radius:25px;padding:5px">
               
								<table cellpadding="0" cellspacing="0" style=" border-collapse: collapse;font-size:14px" align="left">
								  <tr>
								    <th align="left" style="padding:2px;border-left:none;">
								      YAPI KREDI BANKASI :
								     TR50 0006 7010 0000 0012 9142 63</th>
								  </tr>
								  <tr>
								    <th align="left" style="padding:2px;border-left:none;">
								      HALK BANKASI :
								    TR66 0001 2001 5790 0010 1020 05</th>
								  </tr>
								  <tr>
								    <th align="left" style="padding:2px;border-left:none;">
								      ZİRAAT BANKASI :
								    TR79 0001 0002 5697 9929 8550 01</th>
								  </tr> 
								  <tr>
								    <th align="left" style="padding:2px;border-left:none;">
								      onlineislemler.incinet.com.tr</th>
								  </tr>
								</table> 
						
            </td>
          </tr>
                </table>
              </td>
            </tr> 
          <tr class="containerTr">
              <td style="font-weight:bold;padding-top:10px;padding-left:20px">
               <table cellpadding="0" cellspacing="0">
                  
											<xsl:for-each select="n1:Invoice/cbc:Note">
  <tr>
    <td align="left" style="padding:1px;border-left:none;">

      <xsl:choose>
        <!-- İçinde #FAT_OZELALAN3# geçen Note ise -->
        <xsl:when test="contains(., '#FAT_OZELALAN3#')">
          Abone Numarası :
          <xsl:value-of select="substring-after(., '#FAT_OZELALAN3#')" />
        </xsl:when>

        <!-- Diğer tüm Note'lar normal yazılsın -->
        <xsl:otherwise>
          <xsl:value-of select="."/>
        </xsl:otherwise>
      </xsl:choose>

    </td>
  </tr>
                  
											</xsl:for-each>
											    <tr>
								    <td align="left" style="padding:1px;border-left:none;">
                      Kampanya kapsamında verilen indirim ve ücretsiz kullanımlar gösterilmemektedir.
                    </td>
                  </tr> 
                  <tr>
								    <td align="left" style="padding:1px;border-left:none;">
                      Tüm detaylar için incinet.com.tr adresinden veya 0(850) 888 64 64 numaralı telefondan bize ulaşabilirsiniz.
                    </td>
                  </tr>
                </table>
             </td>
            </tr> 
            
             <tr class="containerTr">
              <td style="padding-top:10px;padding-left:10px;vertical-align:top">
                
                <table  >     <img style="width:410px;height:218px;  z-index:-1;position:absolute;border-radius:25px; " 
                            src="data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAcwAAAEtBAMAAAB37U2SAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAADUExURSEjS8FS/nQAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAYdEVYdFNvZnR3YXJlAFBhaW50Lk5FVCA1LjEuOWxu2j4AAAC2ZVhJZklJKgAIAAAABQAaAQUAAQAAAEoAAAAbAQUAAQAAAFIAAAAoAQMAAQAAAAIAAAAxAQIAEAAAAFoAAABphwQAAQAAAGoAAAAAAAAAYAAAAAEAAABgAAAAAQAAAFBhaW50Lk5FVCA1LjEuOQADAACQBwAEAAAAMDIzMAGgAwABAAAAAQAAAAWgBAABAAAAlAAAAAAAAAACAAEAAgAEAAAAUjk4AAIABwAEAAAAMDEwMAAAAABMz8BIJY/XoAAAAFpJREFUeNrtwTEBAAAAwqD1T20MH6AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAOBsPqgAB6IaEIAAAAABJRU5ErkJggg=="/>
         
                      <tr>
                        <td style="width:410px; color:#fff;border-radius:25px; vertical-align:top ">
                
                            <table style="font-weight:none; padding:10px" cellpadding="0" cellspacing="0">
                                <tr>
                       
								    <td align="left" style="padding:1px;color: #fff !important;
    -webkit-print-color-adjust: exact; ">
                            İNCİNET İNTERNET VE İLETİŞİM HİZMETLER TİCARET LİMİTED ŞİRKETİ
                         
                        </td>
                      </tr>
                      <tr>
								    <td align="left" style="padding:1px; color: #fff !important;
    -webkit-print-color-adjust: exact;">
                       SARAYALTI MAH. YILDIRIM BEYAZIT CAD. NO:125 64100 MERKEZ / UŞAK / TÜRKİYE    </td>
                      </tr>
                      
                        <tr>
								    <td align="left" style="padding:1px; color: #fff !important;
    -webkit-print-color-adjust: exact;">
                         TEL :
                         08508886464
                        </td>
                      </tr>
                      
                        
                      
                        <tr>
								    <td align="left" style="padding:1px; color: #fff !important;
    -webkit-print-color-adjust: exact;">
                           WEB :
                         www.incinet.tr
																	
                        </td>
                      </tr>
                        <tr>
								    <td align="left" style="padding:1px; color: #fff !important;
    -webkit-print-color-adjust: exact;">
                           E-POSTA :
                         		musterihizmetleri@incinet.com.tr			
                        </td>
                      </tr>
                      
                        <tr>
								    <td align="left" style="padding:1px;color: #fff !important;
    -webkit-print-color-adjust: exact; ">
                           Vergi Dairesi :
                         UŞAK
                        </td>
                      </tr>
                          <tr>
								    <td align="left" style="padding:1px; color: #fff !important;
    -webkit-print-color-adjust: exact;">
                            
                             VKN :
                            
                           4781210420
                              </td>
                      </tr>
                          
                            </table>
                           
                        </td>
                        <td style="width:40px">
                          
                        </td>
                        <td style="width:410px; color:#fff; vertical-align:top">
                            <div >
                            <table style="font-weight:none">
                              <img style="width:410px;margin-top:-3px" src="data:image/png;base64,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"/>
                            </table>
                            </div>
                        </td>
                      </tr>
                </table>
                
                 </td>
            </tr> 
        </table>
      </xsl:for-each>
      <xsl:call-template name="Paging">
        <xsl:with-param name="index" select="$index + 1" />
        <xsl:with-param name="count" select="$count" />
      </xsl:call-template>
    </xsl:if>
  </xsl:template>
  <xsl:template name="currencyText">
		<xsl:value-of select="format-number(., '###.##0,00', 'european')"/>
		<xsl:if test="@currencyID">
			<xsl:text> </xsl:text>
			<xsl:choose>
				<xsl:when test="@currencyID = 'TRY'">
					<xsl:text> TL</xsl:text>
				</xsl:when>
					<xsl:when test="@currencyID = 'TRL'">
					<xsl:text> TL</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="@currencyID"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
