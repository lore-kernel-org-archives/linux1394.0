Message-ID: <42601A70.8010905@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: 1394 hang on SiS chipset
References: <4257C68E.7010908@informatik.uni-bremen.de> <425EEB01.7050409@s5r6.in-berlin.de> <425F72AD.2090003@informatik.uni-bremen.de> <0EE08A06-1DC7-4937-A2F1-3F71FAFFD65D@mac.com>
In-Reply-To: <0EE08A06-1DC7-4937-A2F1-3F71FAFFD65D@mac.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 15 12:50:08 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Niels <noggin@mac.com>
Cc: linux1394-devel@lists.sourceforge.net

Niels wrote:
> Could you force the connnected device to be root/cycle master?

Not really. The bus is completely inaccessible from the host in this 
situation and it is not a desirable solution to put such hacks into the 
device to work around buggy chipsets.

I thought that the ohci driver might try harder to initialize the 
chipset on startup but after I looked into the driver, I do not think 
there is much more it can do.

  /Arne



