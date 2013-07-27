Date: Sat, 27 Jul 2013 20:39:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fix libdc1394/FlyCap2 iso event regression
Message-ID: <20130727203926.03887ab8@stein>
In-Reply-To: <51ED88B9.1000609@ladisch.de>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein> <20130621083053.638adc2b@stein>
	<CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
	<CAMpL_JGDdSipAignOToOKNdzKD1kzT_GATTPUZqTke7ssREdXQ@mail.gmail.com>
	<CAMpL_JE2KKkVm+ECVwmBXUGO=BuiEvqJKbRxi6pDBA_xMshrfg@mail.gmail.com>
	<20130707092614.0476691d@stein>
	<CAMpL_JE0iZ2ZfBEG45XPdzS=dgBsUF_ERxEYiJ111KX-W7LZxw@mail.gmail.com>
	<20130716151644.2989163c@stein> <51E556E9.20204@ladisch.de>
	<51E5AB59.1030107@ladisch.de> <51ED88B9.1000609@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>, Josep Bosch <jep250@gmail.com>, stepan.salenikovich@gmail.com
Cc: David Moore <david.moore@gmail.com>, linux1394-devel@lists.sf.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Jul 22 Clemens Ladisch wrote:
> Commit 18d627113b83 (firewire: prevent dropping of completed iso packet
> header data) was intended to be an obvious bug fix, but libdc1394 and
> FlyCap2 depend on the old behaviour by ignoring all returned information
> and thus not noticing that not all packets have been received yet.  The
> result was that the video frame buffers would be saved before they
> contained the correct data.
> 
> Reintroduce the old behaviour for old clients.
> 
> Tested-by: Stepan Salenikovich <stepan.salenikovich@gmail.com>
> Tested-by: Josep Bosch <jep250@gmail.com>
> Cc: <stable@vger.kernel.org> # 3.4+
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/core-cdev.c       |  3 +++
>  drivers/firewire/ohci.c            | 10 ++++++++--
>  include/linux/firewire.h           |  1 +
>  include/uapi/linux/firewire-cdev.h |  4 ++--
>  4 files changed, 14 insertions(+), 4 deletions(-)

Thanks to the three of you.  Patch is committed to linux1394.git, will send
a pull request upstream on Monday or so.
-- 
Stefan Richter
-=====-===-= -=== ==-==
http://arcgraph.de/sr/

