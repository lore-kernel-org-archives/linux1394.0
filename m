From: Willem Riede <wriede@riede.org>
Subject: Re: rebuild modules ieee1394 only?
In-reply-to: <"from stefanr"@s5r6.in-berlin.de>
Message-id: <20030615125245.GA998@linnie.riede.org>
MIME-version: 1.0
References: <200306150950.h5F9o8nX008713@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 15 05:52:09 2003
Content-type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, hensley@cs.unc.edu

On 2003.06.15 05:51, Stefan Richter wrote:
> On 14 Jun, Willem Riede wrote:
> > On 2003.06.14 08:28, Justin Hensley wrote:
> >> Now my major problem is that when I rebuild the modules, it thinks the 
> >> version number is 2.4.20-18.9custom (instead of 2.4.20-18.9), so I have 
> >> to force insmod to insert the module.
> >> 
> > Running Red Hat, I guess? All you have to do to avoid that, is to edit
> > /usr/src/linux-2.4.20-18.9/Makefile and remove "custom" from the line
> > "EXTRAVERSION = -18.9custom".
> 
> Do this only if you are absolutely sure that your custom .config
> is identical to the .config RedHat used for their binary kernel
> package.
> 
> Otherwise, leave "custom" in extraversion and build, install, and
> boot a custom kernel.

You're absolutely right. But if you want to continue using the distributed kernel 
with one extra module, copying the config that matches your architecture, say
"cp configs/kernel-2.4.20-i686.config .config" and then remove the custom from
Makefile is a quick and convenient method. I've done it myself successfully.

Regards, Willem Riede.



