Message-ID: <485806EA.1000600@s5r6.in-berlin.de>
Date: Tue, 17 Jun 2008 20:48:10 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Plug dir leak and initialize data structs
References: <200806171207.47258.jwilson@redhat.com>
In-Reply-To: <200806171207.47258.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
...
> Author: Philippe Troin <phil@fifi.org>
> 
> Forward-ported to libraw1394 git tree by Jarod Wilson.
> 
> Signed-off-by: Jarod Wilson <jwilson@redhat.com>
> 
> --
> 
>  src/fw-iso.c       |    2 ++
>  src/fw.c           |   15 ++++++++++++++-
>  tools/testlibraw.c |    1 +

You can precede the changelog with one or more RFC-2822 header 
look-alikes, e.g. "From: primary author", "Date: original date of 
creation", "Subject: if different from the posting's subject", and 
git-am will take these as input for the commit metadata.

Also, you can use "---" as delimiter between changelog and throw-away 
data (diffstat and patch handling instructions).  Otherwise git-am will 
include everything until the first "diff --foo..." or index line into 
the changelog.

BTW, there was a line wrap in the patch.  Or it was just me being too 
stupid to save it properly.

Otherwise:  Almost perfect.  This gets kino going for me too.

At least one crash remains though.  When I click on a preview picture in 
  the timeline window, I get

Time line scene 1
 >> Starting Editor
 >>> iec61883Writer::iec61883Writer port 1 channel 63
 >> Trying XVideo at 720x576
 >>> XvQueryAdaptors count: 2
 >>> Xv: Intel(R) Textured Video: ports 81 - 96
 >>> formats supported: 5
 >>>     0x32595559 (YUY2) packed
 >>>     0x32315659 (YV12) planar
 >>>     0x30323449 (I420) planar
 >>>     0x59565955 (UYVY) packed
 >>>     0x434d5658 (XVMC) planar
 >>> 0: XV_IMAGE, 1920x1088 rate = 1/1
kino: ieee1394io.cc:1416: bool iec61883Writer::Open(bool): Assertion 
`m_handle == 0' failed.
Aborted

-- 
Stefan Richter
-=====-==--- -==- =---=
http://arcgraph.de/sr/



