Message-ID: <59ad55d30702090856o2a3d93e4y552b4bcb42f55e26@mail.gmail.com>
Date: Fri, 9 Feb 2007 11:56:10 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH update] ieee1394: video1394: DMA fix
In-Reply-To: <1171039959.3692.4.camel@PISCES.MIT.EDU>
MIME-Version: 1.0
References: <20070202183848640.00000003564@rodal>
	<1170490150.19711.3.camel@PISCES.MIT.EDU>
	<1170573008.26464.11.camel@PISCES.MIT.EDU>
	<45C5A5C2.3000703@s5r6.in-berlin.de>
	<1170606585.26464.24.camel@PISCES.MIT.EDU>
	<tkrat.4018fc502b0b05aa@s5r6.in-berlin.de>
	<1170724466.4212.6.camel@PISCES.MIT.EDU>
	<45C8FBCE.3010404@s5r6.in-berlin.de>
	<59ad55d30702090830r25561867i5403f5cc44a2f85b@mail.gmail.com>
	<1171039959.3692.4.camel@PISCES.MIT.EDU>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@mit.edu>
Cc: Nicolas Turro <Nicolas.Turro@inrialpes.fr>, Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Robert Hailey <robert@cmediacorp.com>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

On 2/9/07, David Moore <dcm@mit.edu> wrote:
> Sounds perfect Kristian.  If you haven't already, don't forget to use
> GFP_DMA32 in your call to alloc_page() so that we avoid bounce buffers
> on x86_64.

Yup, got that.

Kristian



