From: Willem Riede <l1394@riede.org>
Subject: Re: rebuild modules ieee1394 only?
In-reply-to: <"from hensley"@cs.unc.edu>
Reply-to: l1394@riede.org
Message-id: <20030614130553.GB3265@linnie.riede.org>
MIME-version: 1.0
References: <200306140914.h5E9EYnX006718@hirsch.in-berlin.de>
 <3EEB14F3.4030308@cs.unc.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 14 06:06:09 2003
Content-type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 2003.06.14 08:28, Justin Hensley wrote:
> 
> http://www.tldp.org/HOWTO/Kernel-HOWTO/loadable_modules.html
> 
> Now my major problem is that when I rebuild the modules, it thinks the 
> version number is 2.4.20-18.9custom (instead of 2.4.20-18.9), so I have 
> to force insmod to insert the module.
> 
Running Red Hat, I guess? All you have to do to avoid that, is to edit
/usr/src/linux-2.4.20-18.9/Makefile and remove "custom" from the line
"EXTRAVERSION = -18.9custom".

Success, Willem Riede.



