Message-ID: <45470D2C.1030907@s5r6.in-berlin.de>
Date: Tue, 31 Oct 2006 09:45:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ohci1394: shortcut irq printing
References: <20061030125152.GA4902@martell.zuzino.mipt.ru>
In-Reply-To: <20061030125152.GA4902@martell.zuzino.mipt.ru>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexey Dobriyan <adobriyan@gmail.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

Alexey Dobriyan wrote:
> To print irq number no need to transform to string using %d, then print
> using %s. Just use %d.
...
Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-==- =-=- =====
http://arcgraph.de/sr/



