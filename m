Subject: Re: sbp_parse_wwn
From: "Nicholas A. Bellinger" <nab@linux-iscsi.org>
In-Reply-To: <50170E3D.6070700@redhat.com>
References: <50170E3D.6070700@redhat.com>
Date: Mon, 30 Jul 2012 15:46:03 -0700
Message-ID: <1343688363.22538.570.camel@haakon2.linux-iscsi.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andy Grover <agrover@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, target-devel <target-devel@vger.kernel.org>

On Mon, 2012-07-30 at 15:44 -0700, Andy Grover wrote:
> Hi Chris,
> 
> I'm looking at sbp_parse_wwn and wondering if it can't be simpler. What
> format is is converting from? Does this function need to handle \0 and
> \n or can it just fail unless 16 ascii chars in (0-9 or a-f) are given?
> 
> Why is SBP_NAMELEN 32 instead of 16?
> 
> Should we let the name format start with "0x" so it lines up with guids
> in sysfs?
> 
> Thanks -- Regards -- Andy
> 
> p.s. accessed a sbp target lun on Win7 without issue! very cool.

Screenshot for the wiki..?  ;)





