Subject: Patch: Added NULL-pointer checks to video1394.c
MIME-Version: 1.0
From: markus.tavenrath@philips.com
Message-ID: <OF67ECA6BC.6979589D-ONC1256F97.00301F86-C1256F97.00443321@philips.com>
Content-Type: multipart/alternative; boundary="=_alternative 004432DAC1256F97_="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 28 04:26:06 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multipart message in MIME format.
--=_alternative 004432DAC1256F97_=
Content-Type: text/plain; charset="US-ASCII"

Hi,

the function find_ctx returns a NULL pointer if it does not find an 
context for the given channel. In video1394_ioctl neither there is a test 
if the channel is valid nor the result of find_ctx is checked for NULL. 
Hence calling ioctl with an channel not initialised within the video1394 
driver will produce an kernel exception and crash the driver. The 
following patch adds the necessary NULL-pointer checks to prevent such 
crashed. It's been checked against kernel 2.4.29.

Greetings,

Markus Tavenrath


--- linux-2.4.29/drivers/ieee1394/video1394.c   2004-08-08 
01:26:04.000000000 +0200
+++ linux-2.4.29-video1394/drivers/ieee1394/video1394.c 2005-01-28 
09:01:11.000000000 +0100
@@ -22,10 +22,12 @@
    with each open -- so release won't kill all iso transfers */
 
 /* Damien Douxchamps: Fix failure when the number of DMA pages per frame 
is
    one */
 
+/* Markus Tavenrath: added some NULL-pointer checks */
+
 #include <linux/config.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/slab.h>
 #include <linux/interrupt.h>
@@ -876,10 +878,11 @@
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_RECEIVE, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
                if ((v.buffer<0) || (v.buffer>d->num_desc)) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
@@ -940,10 +943,11 @@
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_RECEIVE, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
                if ((v.buffer<0) || (v.buffer>d->num_desc)) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
@@ -1025,10 +1029,11 @@
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_TRANSMIT, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
                if ((v.buffer<0) || (v.buffer>d->num_desc)) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
@@ -1129,10 +1134,11 @@
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_TRANSMIT, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
                if ((v.buffer<0) || (v.buffer>d->num_desc)) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
--=_alternative 004432DAC1256F97_=
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"


<br><font size=2 face="sans-serif">Hi,</font>
<br>
<br><font size=2 face="sans-serif">the function find_ctx returns a NULL
pointer if it does not find an context for the given channel. In video1394_ioctl
neither there is a test if the channel is valid nor the result of find_ctx
is checked for NULL. Hence calling ioctl with an channel not initialised
within the video1394 driver will produce an kernel exception and crash
the driver. The following patch adds the necessary NULL-pointer checks
to prevent such crashed. It's been checked against kernel 2.4.29.</font>
<br>
<br><font size=2 face="sans-serif">Greetings,</font>
<br>
<br><font size=2 face="sans-serif">Markus Tavenrath</font>
<br>
<br>
<br><font size=2 face="sans-serif">--- linux-2.4.29/drivers/ieee1394/video1394.c
&nbsp; &nbsp; &nbsp; &nbsp;2004-08-08 01:26:04.000000000 +0200</font>
<br><font size=2 face="sans-serif">+++ linux-2.4.29-video1394/drivers/ieee1394/video1394.c
&nbsp; &nbsp; &nbsp; &nbsp;2005-01-28 09:01:11.000000000 +0100</font>
<br><font size=2 face="sans-serif">@@ -22,10 +22,12 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; with each open -- so release
won't kill all iso transfers */</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;/* Damien Douxchamps: Fix failure
when the number of DMA pages per frame is</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; one */</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+/* Markus Tavenrath: added some NULL-pointer
checks */</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/config.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/kernel.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/list.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/slab.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/interrupt.h&gt;</font>
<br><font size=2 face="sans-serif">@@ -876,10 +878,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (copy_from_user(&amp;v, (void *)arg,
sizeof(v)))</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d = find_ctx(&amp;ctx-&gt;context_list,
OHCI_ISO_RECEIVE, v.channel);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d == NULL) return -EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR,
ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;&quot;Buffer %d out of range&quot;,v.buffer);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">@@ -940,10 +943,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (copy_from_user(&amp;v, (void *)arg,
sizeof(v)))</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d = find_ctx(&amp;ctx-&gt;context_list,
OHCI_ISO_RECEIVE, v.channel);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d == NULL) return -EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR,
ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;&quot;Buffer %d out of range&quot;,v.buffer);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">@@ -1025,10 +1029,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (copy_from_user(&amp;v, (void *)arg,
sizeof(v)))</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d = find_ctx(&amp;ctx-&gt;context_list,
OHCI_ISO_TRANSMIT, v.channel);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d == NULL) return -EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR,
ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;&quot;Buffer %d out of range&quot;,v.buffer);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">@@ -1129,10 +1134,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (copy_from_user(&amp;v, (void *)arg,
sizeof(v)))</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d = find_ctx(&amp;ctx-&gt;context_list,
OHCI_ISO_TRANSMIT, v.channel);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d == NULL) return -EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR,
ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;&quot;Buffer %d out of range&quot;,v.buffer);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
--=_alternative 004432DAC1256F97_=--



