Message-Id: <20030830.180050.78727246.yosimoto@limu.is.kyushu-u.ac.jp>
Subject: Re: libcam1394: multiple cameras problem
From: Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>
In-Reply-To: <1062232120.3f506038a3d7b@webmail.cheapnet.it>
References: <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it>
	<20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>
	<1062232120.3f506038a3d7b@webmail.cheapnet.it>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 30 02:02:01 2003
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mauri@pop.cheapnet.it
Cc: linux1394-devel@lists.sourceforge.net

 mauri@pop.cheapnet.it  wrote: 

> Dear Mr. Yoshimoto,
> 
> I think I have found news bugs on the latest version libcam1394-0.1.8rc1.

> linux:~ # cam1394 -I
>  camera id: 412316860765 ch: 0 320x240 YUV(4:2:2)@30fps 100Mbps
>  camera id: 416611827721 ch: 0 320x240 YUV(4:2:2)@30fps 100Mbps
 
 You have to assign unique channel per each camara with '-c' option.
 
$ cam1394 -c 0 412316860765
$ cam1394 -c 1 416611827721
$ cam1394 -I
$ cam1394 -S 
  :

 If there's another question about libcam1394, please email only to me.
-- 
 Hiromasa YOSHIMOTO  http://limu.is.kyushu-u.ac.jp/~yosimoto/






