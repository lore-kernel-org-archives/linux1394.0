Message-Id: <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp>
Subject: Re: Troubles with libcam1394
From: Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>
In-Reply-To: <1061492166.3f4515c60b09e@webmail.cheapnet.it>
References: <1061472711.3f44c9c790861@webmail.cheapnet.it>
	<1061485092.663.7.camel@dan>
	<1061492166.3f4515c60b09e@webmail.cheapnet.it>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 21 20:26:43 2003
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mauri@pop.cheapnet.it
Cc: linux1394-devel@lists.sourceforge.net

 Dir list,
 I'm the author of the libcam1394.

 mauri@pop.cheapnet.it  wrote: 

> I tried to contact the author of libcam1394 some weeks ago, but got no answer.

 I must apologize for the delayed reply.

 I'm very busy and forgot that the '-O' option has not been implemented yet.
 Last night, I've implemented the option and uploaded libcam1394-0.1.7.tar.gz 
 to my web site;
 http://limu.is.kyushu-u.ac.jp/~yosimoto/ieee1394/

 With this version, you can get one ppm-file as follows.
 $ cam1394 -O --filename=foo.ppm 

 If you have any other questions, please feel free to email me.
 I'll reply as soon as possible...

 thanks,
-- 
 Hiromasa YOSHIMOTO  http://limu.is.kyushu-u.ac.jp/~yosimoto/



