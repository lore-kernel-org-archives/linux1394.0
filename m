Message-ID: <4836E516.1090103@s5r6.in-berlin.de>
Date: Fri, 23 May 2008 17:39:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] raw1394: Push the BKL down into the driver ioctls
References: <20080522223351.22e09d20@core> <48369B0D.7050309@s5r6.in-berlin.de>
	<20080523115741.5d695706@core>
In-Reply-To: <20080523115741.5d695706@core>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alan Cox <alan@localhost>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

>> Alan Cox wrote:
>>> Actually in this case wrap the function for now.

I committed it to linux1394-2.6.git#for-next and will send it to Linus 
the next time I have something to pull for him.  I expect that to be 
shortly after 2.6.26 was released.  Is this early enough for your 
file-ops .ioctl removal plan?
-- 
Stefan Richter
-=====-==--- -=-= =-===
http://arcgraph.de/sr/



