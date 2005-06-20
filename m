Subject: Re: Master/Slave Problem
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1817176221.20050619174845@Tu-Clausthal.de>
References: <1817176221.20050619174845@Tu-Clausthal.de>
Message-Id: <1119277402.4917.20.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 20 07:32:51 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tim Winkler <Tim.Winkler@Tu-Clausthal.de>
Cc: linux1394-devel@lists.sourceforge.net

You need a newer version of ieee1394 subsystem than the one in the
kernel 2.6 provided by your distribution. Try the latest 2.6.12-rc or
use the trunk from our Subversion on a 2.6.11 kernel.

On Sun, 2005-06-19 at 17:48 +0200, Tim Winkler wrote:
> Hi Guys,
> 
> I just have bought this external firewire enclosure
> 
> http://kc31n.mapower.com.tw/mapower/Product.asp?CateID=96&LineID=13
> 
> its using the Oxford 911 Bridge.
> 
> Its equiped with 6 harddisks in Master/Slave Configuration
> 
> The Problem now is, only the Drives configured as Master are visible.
> 
> Searching the archive revealed that this seems to be a known problem,
> but I havent found a solution in the archive.
> 
> Is there any help available?
> 
> (System is SuSE 9.2 Pro / Kernel 2.6)
> 
> 
> Best regards,
> Tim





