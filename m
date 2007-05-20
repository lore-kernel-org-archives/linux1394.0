Message-ID: <464F900A.10900@s5r6.in-berlin.de>
Date: Sun, 20 May 2007 02:02:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
References: <20070507021447.GA22197@vana.vc.cvut.cz>
	<200705200155.26825.arnd@arndb.de>
In-Reply-To: <200705200155.26825.arnd@arndb.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org, linux-kernel@vger.kernel.org

Arnd Bergmann wrote:
> On Monday 07 May 2007, Petr Vandrovec wrote:
>> +struct raw1394_cycle_timer32 {
>> +        __u32 cycle_timer;
>> +        __u64 local_time;
>> +} __attribute__((packed));
> 
> Note that this data structure only needs conversion on x86_64 and ia64, but
> not on powerpc and other 64 bit architectures that align __u64 also in
> 32 bit mode.

Is this conversion just unnecessary or actually harmful on ppc64 and others?
-- 
Stefan Richter
-=====-=-=== -=-= =-=--
http://arcgraph.de/sr/



