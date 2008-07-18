Message-ID: <4880856A.5050107@s5r6.in-berlin.de>
Date: Fri, 18 Jul 2008 13:58:34 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PATCH] firewire: add padding to some struct
References: <416379761.08031@ustc.edu.cn> <488080B1.8010207@s5r6.in-berlin.de>
In-Reply-To: <488080B1.8010207@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: JiSheng Zhang <jszhang3@mail.ustc.edu.cn>
Cc: krh@redhat.com, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> I don't understand what the problem is.  As long as both kernel and
> library use "response.data" or "&response + offsetof(typeof(response),
> data)", they will write and read at the correct location.

PS, of course the math of the latter should look more like
	(char *)&response + offsetof(...)
-- 
Stefan Richter
-=====-==--- -=== =--=-
http://arcgraph.de/sr/



