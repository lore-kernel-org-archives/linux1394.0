Message-ID: <4CC2CB4B.8040600@s5r6.in-berlin.de>
Date: Sat, 23 Oct 2010 13:47:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] firewire: nosy: char device is not seekable
References: <tkrat.42de7ec9907e63aa@s5r6.in-berlin.de>
	<201010131554.43089.arnd@arndb.de>
	<tkrat.f853df65a5128ca0@s5r6.in-berlin.de>
	<201010231057.18135.arnd@arndb.de>
In-Reply-To: <201010231057.18135.arnd@arndb.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnd Bergmann <arnd@arndb.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Arnd Bergmann wrote:
> Most likely you also want the nonseekeable_open, which would prevent
> both llseek and pread/pwrite, whereas leaving out llseek currently
> only prevents llseek.

Right, thanks for the reminder.
-- 
Stefan Richter
-=====-==-=- =-=- =-===
http://arcgraph.de/sr/



