Message-ID: <3F9E4FB3.6010706@basmevissen.nl>
From: Bas Mevissen <ml@basmevissen.nl>
MIME-Version: 1.0
Subject: Re: This bug appears under 2.6.0-test8 as well
References: <20031018132741.GV866@phunnypharm.org> <20031018180741.69117.qmail@web40912.mail.yahoo.com> <20031018194617.GZ866@phunnypharm.org> <20031027201348.GH4511@matchmail.com> <20031027202131.GW7904@phunnypharm.org>
In-Reply-To: <20031027202131.GW7904@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 03:20:09 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:

> 
> # cd /usr/src/linux-2.6.0-test9
> # rm -rf drivers/ieee1394
> # wget -o trunk.tar.gz http://www.linux1394.org/viewcvs/trunk/trunk.tar.gz?tarball=1
> # tar zxf trunk.tar.gz 
> # mv trunk drivers/ieee1394
> # rm -f trunk.tar.gz
> 
> It doesn't get any simpler than that.
> 

One step simpler would be when the version number is filled in in the 
source files from the tarball. Last time I checked, there was nothing 
filled in there.

Bas.






