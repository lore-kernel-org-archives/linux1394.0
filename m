Message-ID: <4805F9D1.5050602@s5r6.in-berlin.de>
Date: Wed, 16 Apr 2008 15:06:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fix sourceID read from wrong quadlet
References: <408349802.26451@ustc.edu.cn>
In-Reply-To: <408349802.26451@ustc.edu.cn>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: jszhang3@mail.ustc.edu.cn
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

jszhang3@mail.ustc.edu.cn wrote:
> From JiSheng Zhang <jszhang3@mail.ustc.edu.cn>
> 
> In Asynchronous Receive Requests, the sourceID is in the second quadlet(OHCI 
> specification, section 8.7.1).

This has been fixed in Linux 2.6.25-rc1 by commit 
478b233eda81bfe41307512b8336fd688c6553e0 .  Thank you nevertheless,
-- 
Stefan Richter
-=====-==--- -=-- =----
http://arcgraph.de/sr/



