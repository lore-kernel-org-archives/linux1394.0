Message-Id: <200306150950.h5F9o8nX008713@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: rebuild modules ieee1394 only?
In-Reply-To: <20030614130553.GB3265@linnie.riede.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 15 02:51:14 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: hensley@cs.unc.edu, l1394@riede.org

On 14 Jun, Willem Riede wrote:
> On 2003.06.14 08:28, Justin Hensley wrote:
>> Now my major problem is that when I rebuild the modules, it thinks the 
>> version number is 2.4.20-18.9custom (instead of 2.4.20-18.9), so I have 
>> to force insmod to insert the module.
>> 
> Running Red Hat, I guess? All you have to do to avoid that, is to edit
> /usr/src/linux-2.4.20-18.9/Makefile and remove "custom" from the line
> "EXTRAVERSION = -18.9custom".

Do this only if you are absolutely sure that your custom .config
is identical to the .config RedHat used for their binary kernel
package.

Otherwise, leave "custom" in extraversion and build, install, and
boot a custom kernel.
-- 
Stefan Richter
-=====-=--== -==- -====
http://arcgraph.de/sr/




