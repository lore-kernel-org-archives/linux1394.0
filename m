Message-ID: <3F3D0CFC.CF4C7826@cray.com>
From: Mark Norem <norem@cray.com>
MIME-Version: 1.0
Subject: seeking knowledge
Content-Type: multipart/mixed;
 boundary="------------AF99E7F4E8E9ADB421572781"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 15 10:00:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------AF99E7F4E8E9ADB421572781
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hello All,

I'm a newbie, studying the 1394b architecture/Linux driver to utilize
the bus for protected asynchronous transactions only. With exceptions of
possible broadcast transfers. Fundamentally, the plan is to disable
isochronous transaction and  asnychronous streaming capabilities.

After studying the driver, I see code related to the FCP command and FCP
response registers. It appears these transactions are asynchronous
stream packets, however I'm not clear what they are used for, or how
they are utilized. Can someone fill me in on the aspects of these
registers?

On another note:
Is it possible to isolate resets from propagating to multiple PHY ports
on a single card? Could each port be assigned a unique bus number?

Appreciate any feedback,
Mark



--------------AF99E7F4E8E9ADB421572781
Content-Type: text/x-vcard; charset=us-ascii;
 name="norem.vcf"
Content-Transfer-Encoding: 7bit
Content-Description: Card for Mark Norem
Content-Disposition: attachment;
 filename="norem.vcf"

begin:vcard 
n:Norem;Mark 
tel;work:(715) 726-4627
x-mozilla-html:FALSE
org:Cray Inc.;Engineering Diagnostics
adr:;;PO Box 6000;Chippewa Falls;Wisconsin;54729;USA
version:2.1
email;internet:norem@cray.com
title:Software Engineer
x-mozilla-cpt:;-608
fn:Mark Norem
end:vcard

--------------AF99E7F4E8E9ADB421572781--




