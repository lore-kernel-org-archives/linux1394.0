Subject: Re: debugging IEEE1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3DB42C08.8040808@mobileye.com>
References: <200210202048.g9KKmObi015973@hirsch.in-berlin.de>
		<3DB3E7B1.1050908@mobileye.com>
	<1035209950.21042.2.camel@kino.dennedy.org>  <3DB42C08.8040808@mobileye.com>
Message-Id: <1035220452.21042.21.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:21:05 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eyal Bagon <eyal@mobileye.com>
Cc: bcollins@debian.org, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-21 at 12:32, Eyal Bagon wrote:
> will these drivers solve my problem ? where can I find a version of them 
> that contains the correct patches that will allow me to be able to see 
> the correct nodes on the ieee bus ?
[...] 
> On Wed, Oct 16, 2002 at 07:07:23PM +0200, Eyal Bagon wrote:
> 
>  > hello
>  >
>  > it seems that we are getting closer - I received :
>  >
>  > <7>ohci1394_0: Received OHCI evt_* error 0x3
>  > <3>ieee1394: ConfigROM quadlet transaction error for node 00:1023
>  >
>  > where should I look next ?
> 
That error is not significant IMO because that is nodemgr failing to
read a quadlet, and the function of the nodemgr is really not that
important at this time--except to produce the /proc/bus/ieee1394/devices
you were told to read. I have seen this error many times before in my
logs. Meanwhile, myself and many others have been successfully using
Digital Camera applications on Linux 1394 for about two years. Does your
device show up on gscanbus? Have you tried using libdc1394 or Coriander?
These applications read configROM on their own without the use of
nodemgr and with functions that retry a number of times before giving
up.





