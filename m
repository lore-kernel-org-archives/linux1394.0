Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041220015320.GO21288@stusta.de>
References: <20041220015320.GO21288@stusta.de>
Message-Id: <1103508610.3724.69.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 19 18:19:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, linux-kernel@vger.kernel.org

On Mon, 2004-12-20 at 02:53 +0100, Adrian Bunk wrote:
> The patch below removes 41 unneeded EXPORT_SYMBOL's.

Unneeded according to whom, just you? These functions are part of an
API. How do I know someone is not using these in a custom ieee1394
kernel module in some industrial or research setting or something new
under development to be contributed to linux1394 project?





