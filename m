Subject: Patch: single framebuffer in video1394 
MIME-Version: 1.0
From: markus.tavenrath@philips.com
Message-ID: <OF5008760D.5E6C7A91-ONC1256FA4.00330BD5-C1256FA4.0033C6BB@philips.com>
Content-Type: multipart/alternative; boundary="=_alternative 0033C64AC1256FA4_="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 10 01:27:06 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multipart message in MIME format.
--=_alternative 0033C64AC1256FA4_=
Content-Type: text/plain; charset="US-ASCII"

Hi,

the following patch makes it possible to use only a single buffer (instead 
of at least 3 for stable transmission) when using video1394 driver. I've 
tested receiving
images but I do not have hardware to test sending images.  Is anyone 
interessted in testing the sender part?

Greetings,

Markus Tavenrath

---- cut here ---
diff -bBdNrw -U5 linux-2.4.29/drivers/ieee1394/video1394.c 
linux-2.4.29-video1394/drivers/ieee1394/video1394.c
--- linux-2.4.29/drivers/ieee1394/video1394.c   2004-08-08 
01:26:04.000000000 +0200
+++ linux-2.4.29-video1394/drivers/ieee1394/video1394.c 2005-02-10 
10:02:32.000000000 +0100
@@ -22,10 +22,17 @@
    with each open -- so release won't kill all iso transfers */
 
 /* Damien Douxchamps: Fix failure when the number of DMA pages per frame 
is
    one */
 
+/* Markus Tavenrath <speedygoo@speedygoo.de> : 
+   - added NULL-pointer checks  in video1394_ioctl
+   - fixed checks for valid buffer-numbers in video1394_icotl
+   - changed the ways the dma prg's are used, now it's possible to use
+     even a single buffer
+*/
+
 #include <linux/config.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/slab.h>
 #include <linux/interrupt.h>
@@ -98,10 +105,11 @@
 
         struct dma_cmd **ir_prg;
        struct it_dma_prg **it_prg;
 
        unsigned int *buffer_status;
+       unsigned int *buffer_prg_assignment;
         struct timeval *buffer_time; /* time when the buffer was received 
*/
        unsigned int *last_used_cmd; /* For ISO Transmit with 
                                        variable sized packets only ! */
        int ctrlClear;
        int ctrlSet;
@@ -133,10 +141,12 @@
 
 #ifdef DBGMSG
 #undef DBGMSG
 #endif
 
+#define VIDEO1394_DEBUG
+
 #ifdef VIDEO1394_DEBUG
 #define DBGMSG(card, fmt, args...) \
 printk(KERN_INFO "video1394_%d: " fmt "\n" , card , ## args)
 #else
 #define DBGMSG(card, fmt, args...)
@@ -181,10 +191,12 @@
        if (d->it_prg)
                kfree(d->it_prg);
 
        if (d->buffer_status)
                kfree(d->buffer_status);
+       if (d->buffer_prg_assignment)
+               kfree(d->buffer_prg_assignment);
        if (d->buffer_time)
                kfree(d->buffer_time);
        if (d->last_used_cmd)
                kfree(d->last_used_cmd);
        if (d->next_buffer)
@@ -223,21 +235,22 @@
        init_waitqueue_head(&d->waitq);
 
        /* Init the regions for easy cleanup */
        dma_region_init(&d->dma);
 
-       if (dma_region_alloc(&d->dma, d->num_desc * d->buf_size, 
ohci->dev,
+       if (dma_region_alloc(&d->dma, (d->num_desc - 1) * d->buf_size, 
ohci->dev,
                             PCI_DMA_BIDIRECTIONAL)) {
                PRINT(KERN_ERR, ohci->id, "Failed to allocate dma 
buffer");
                free_dma_iso_ctx(d);
                return NULL;
        }
 
-       if (type == OHCI_ISO_RECEIVE)
+       if (type == OHCI_ISO_RECEIVE) {
                ohci1394_init_iso_tasklet(&d->iso_tasklet, type,
                                          wakeup_dma_ir_ctx,
                                          (unsigned long) d);
+       }
        else
                ohci1394_init_iso_tasklet(&d->iso_tasklet, type,
                                          wakeup_dma_it_ctx,
                                          (unsigned long) d);
 
@@ -335,10 +348,12 @@
                }
        }
 
        d->buffer_status = kmalloc(d->num_desc * sizeof(unsigned int),
                                   GFP_KERNEL);
+       d->buffer_prg_assignment = kmalloc(d->num_desc * sizeof(unsigned 
int),
+                                  GFP_KERNEL);
        d->buffer_time = kmalloc(d->num_desc * sizeof(struct timeval),
                                   GFP_KERNEL);
        d->last_used_cmd = kmalloc(d->num_desc * sizeof(unsigned int),
                                   GFP_KERNEL);
        d->next_buffer = kmalloc(d->num_desc * sizeof(int),
@@ -347,10 +362,17 @@
        if (d->buffer_status == NULL) {
                PRINT(KERN_ERR, ohci->id, "Failed to allocate 
buffer_status");
                free_dma_iso_ctx(d);
                return NULL;
        }
+
+       if (d->buffer_prg_assignment == NULL) {
+               PRINT(KERN_ERR, ohci->id, "Failed to allocate 
buffer_prg_assignment");
+               free_dma_iso_ctx(d);
+               return NULL;
+       }
+
        if (d->buffer_time == NULL) {
                PRINT(KERN_ERR, ohci->id, "Failed to allocate 
buffer_time");
                free_dma_iso_ctx(d);
                return NULL;
        }
@@ -363,10 +385,11 @@
                PRINT(KERN_ERR, ohci->id, "Failed to allocate 
next_buffer");
                free_dma_iso_ctx(d);
                return NULL;
        }
        memset(d->buffer_status, 0, d->num_desc * sizeof(unsigned int));
+       memset(d->buffer_prg_assignment, 0, d->num_desc * sizeof(unsigned 
int));
        memset(d->buffer_time, 0, d->num_desc * sizeof(struct timeval));
        memset(d->last_used_cmd, 0, d->num_desc * sizeof(unsigned int));
        memset(d->next_buffer, -1, d->num_desc * sizeof(int));
 
         spin_lock_init(&d->lock);
@@ -387,15 +410,28 @@
        for (i = 2; i < d->nb_cmd - 1; i++)
                d->ir_prg[n][i].status = cpu_to_le32(PAGE_SIZE);
        d->ir_prg[n][i].status = cpu_to_le32(d->left_size);
 }
 
+static void reprogram_dma_ir_prg(struct dma_iso_ctx *d, int n, int 
buffer, int flags) {
+  struct dma_cmd *ir_prg = d->ir_prg[n];
+  unsigned long buf = (unsigned long)d->dma.kvirt + buffer * d->buf_size;
+  int i;
+
+  d->buffer_prg_assignment[n] = buffer; // in untere funktion einsetzen?
+  for (i=1;i<d->nb_cmd-1;i++) {
+               ir_prg[i].address = 
cpu_to_le32(dma_region_offset_to_bus(&d->dma,
+                                               (buf+(i-1)*PAGE_SIZE) -
+                                               (unsigned 
long)d->dma.kvirt));
+       }
+}
+
 static void initialize_dma_ir_prg(struct dma_iso_ctx *d, int n, int 
flags)
 {
        struct dma_cmd *ir_prg = d->ir_prg[n];
        struct dma_prog_region *ir_reg = &d->prg_reg[n];
-       unsigned long buf = (unsigned long)d->dma.kvirt + n * d->buf_size;
+       unsigned long buf = (unsigned long)d->dma.kvirt + 0 * d->buf_size;
        int i;
 
        /* the first descriptor will read only 4 bytes */
        ir_prg[0].control = cpu_to_le32(DMA_CTL_INPUT_MORE | 
DMA_CTL_UPDATE |
                DMA_CTL_BRANCH | 4);
@@ -411,12 +447,14 @@
        /* if there is *not* only one DMA page per frame (hence, 
d->nb_cmd==2) */
        if (d->nb_cmd>2) {
                /* the second descriptor will read PAGE_SIZE-4 bytes */
                ir_prg[1].control = cpu_to_le32(DMA_CTL_INPUT_MORE | 
DMA_CTL_UPDATE |
                                                DMA_CTL_BRANCH | 
(PAGE_SIZE-4));
+ 
                ir_prg[1].address = 
cpu_to_le32(dma_region_offset_to_bus(&d->dma, (buf + 4) -
                                                (unsigned 
long)d->dma.kvirt));
+
                ir_prg[1].branchAddress = 
cpu_to_le32((dma_prog_region_offset_to_bus(ir_reg,
                                           2 * sizeof(struct dma_cmd)) & 
0xfffffff0) | 0x1);
 
                for (i=2;i<d->nb_cmd-1;i++) {
                        ir_prg[i].control = cpu_to_le32(DMA_CTL_INPUT_MORE 
| DMA_CTL_UPDATE | 
@@ -434,10 +472,12 @@
                ir_prg[i].control = cpu_to_le32(DMA_CTL_INPUT_MORE | 
DMA_CTL_UPDATE | 
                                                DMA_CTL_IRQ | 
DMA_CTL_BRANCH | d->left_size);
                ir_prg[i].address = 
cpu_to_le32(dma_region_offset_to_bus(&d->dma,
                                                (buf+(i-1)*PAGE_SIZE) -
                                                (unsigned 
long)d->dma.kvirt));
+               ir_prg[i].branchAddress = 0;
+
        }
        else { 
               /* only one DMA page is used. Read d->left_size immediately 
and */
               /* generate an interrupt as this is also the last page */
               ir_prg[1].control = cpu_to_le32(DMA_CTL_INPUT_MORE | 
DMA_CTL_UPDATE | 
@@ -503,11 +543,11 @@
        spin_lock(&d->lock);
 
        for (i = 0; i < d->num_desc; i++) {
                if (d->ir_prg[i][d->nb_cmd-1].status & 
cpu_to_le32(0xFFFF0000)) {
                        reset_ir_status(d, i);
-                       d->buffer_status[i] = VIDEO1394_BUFFER_READY;
+                       d->buffer_status[d->buffer_prg_assignment[i]] = 
VIDEO1394_BUFFER_READY;
                        do_gettimeofday(&d->buffer_time[i]);
                }
        }
 
        spin_unlock(&d->lock);
@@ -580,20 +620,34 @@
                if (d->it_prg[i][d->last_used_cmd[i]].end.status & 
                    cpu_to_le32(0xFFFF0000)) {
                        int next = d->next_buffer[i];
                        put_timestamp(ohci, d, next);
                        d->it_prg[i][d->last_used_cmd[i]].end.status = 0;
-                       d->buffer_status[i] = VIDEO1394_BUFFER_READY;
+                       d->buffer_status[d->buffer_prg_assignment[i]] = 
VIDEO1394_BUFFER_READY;
                }
        }
 
        spin_unlock(&d->lock);
 
        if (waitqueue_active(&d->waitq))
                wake_up_interruptible(&d->waitq);
 }
 
+static void reprogram_dma_it_prg(struct dma_iso_ctx  *d, int n, int 
buffer, int sync_tag)
+{
+       struct it_dma_prg *it_prg = d->it_prg[n];
+       unsigned long buf = (unsigned long)d->dma.kvirt + buffer * 
d->buf_size;
+       int i;
+
+       d->buffer_prg_assignment[n] = buffer; // in untere funktion 
einsetzen?
+       for (i=0;i<d->nb_cmd;i++) {
+         it_prg[i].end.address =
+               cpu_to_le32(dma_region_offset_to_bus(&d->dma, 
(buf+i*d->packet_size) -
+        (unsigned long)d->dma.kvirt));
+       }
+}
+
 static void initialize_dma_it_prg(struct dma_iso_ctx *d, int n, int 
sync_tag)
 {
        struct it_dma_prg *it_prg = d->it_prg[n];
        struct dma_prog_region *it_reg = &d->prg_reg[n];
        unsigned long buf = (unsigned long)d->dma.kvirt + n * d->buf_size;
@@ -779,11 +833,11 @@
                        return -EFAULT;
                }
 
                if (cmd == VIDEO1394_IOC_LISTEN_CHANNEL || cmd == 
VIDEO1394_LISTEN_CHANNEL) {
                        d = alloc_dma_iso_ctx(ohci, OHCI_ISO_RECEIVE,
-                                             v.nb_buffers, v.buf_size, 
+                                             v.nb_buffers + 1, 
v.buf_size, 
                                              v.channel, 0);
 
                        if (d == NULL) {
                                PRINT(KERN_ERR, ohci->id, 
                                      "Couldn't allocate ir context");
@@ -800,11 +854,11 @@
                              "iso context %d listen on channel %d",
                              d->ctx, v.channel);
                }
                else {
                        d = alloc_dma_iso_ctx(ohci, OHCI_ISO_TRANSMIT,
-                                             v.nb_buffers, v.buf_size, 
+                                             v.nb_buffers + 1, 
v.buf_size, 
                                              v.channel, v.packet_size);
 
                        if (d == NULL) {
                                PRINT(KERN_ERR, ohci->id, 
                                      "Couldn't allocate it context");
@@ -871,17 +925,19 @@
        case VIDEO1394_LISTEN_QUEUE_BUFFER:
        case VIDEO1394_IOC_LISTEN_QUEUE_BUFFER:
        {
                struct video1394_wait v;
                struct dma_iso_ctx *d;
+               int next_prg;
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_RECEIVE, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
-               if ((v.buffer<0) || (v.buffer>d->num_desc)) {
+               if ((v.buffer<0) || (v.buffer>=(d->num_desc - 1))) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
                }
 
@@ -894,28 +950,30 @@
                        return -EFAULT;
                }
 
                d->buffer_status[v.buffer]=VIDEO1394_BUFFER_QUEUED;
 
-               if (d->last_buffer>=0)
+               next_prg = (d->last_buffer + 1) % d->num_desc;
+               if (d->last_buffer>=0) {
 d->ir_prg[d->last_buffer][d->nb_cmd-1].branchAddress =
- cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer], 0)
+ cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[next_prg], 0)
                                        & 0xfffffff0) | 0x1);
+               }
 
-               d->last_buffer = v.buffer;
-
+               d->last_buffer = next_prg;
+               reprogram_dma_ir_prg(d, d->last_buffer, v.buffer, 
d->flags); 
                d->ir_prg[d->last_buffer][d->nb_cmd-1].branchAddress = 0;
 
                spin_unlock_irqrestore(&d->lock,flags);
 
                if (!(reg_read(ohci, d->ctrlSet) & 0x8000)) 
                {
                        DBGMSG(ohci->id, "Starting iso DMA 
ctx=%d",d->ctx);
 
                        /* Tell the controller where the first program is 
*/
                        reg_write(ohci, d->cmdPtr,
- dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer], 0) | 0x1);
+ dma_prog_region_offset_to_bus(&d->prg_reg[d->last_buffer], 0) | 0x1);
 
                        /* Run IR context */
                        reg_write(ohci, d->ctrlSet, 0x8000);
                }
                else {
@@ -934,18 +992,19 @@
        case VIDEO1394_IOC_LISTEN_WAIT_BUFFER:
        case VIDEO1394_IOC_LISTEN_POLL_BUFFER:
        {
                struct video1394_wait v;
                struct dma_iso_ctx *d;
-               int i;
+               int i = 0;
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_RECEIVE, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
-               if ((v.buffer<0) || (v.buffer>d->num_desc)) {
+               if ((v.buffer<0) || (v.buffer>=(d->num_desc-1))) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
                }
 
@@ -964,11 +1023,11 @@
                            /* for polling, return error code EINTR */
                            spin_unlock_irqrestore(&d->lock, flags);
                            return -EINTR;
                        }
 
-#if 1
+#if 0
                        while (d->buffer_status[v.buffer]!=
                              VIDEO1394_BUFFER_READY) {
                                spin_unlock_irqrestore(&d->lock, flags);
                                interruptible_sleep_on(&d->waitq);
                                spin_lock_irqsave(&d->lock, flags);
@@ -981,10 +1040,13 @@
                        if (wait_event_interruptible(d->waitq, 
 d->buffer_status[v.buffer]
                                                     == 
VIDEO1394_BUFFER_READY)
                            == -ERESTARTSYS)
                                return -EINTR;
+ 
+                       d->buffer_status[v.buffer] = 
VIDEO1394_BUFFER_READY;
+
 #endif
                        d->buffer_status[v.buffer]=VIDEO1394_BUFFER_FREE;
                        break;
                default:
                        PRINT(KERN_ERR, ohci->id, 
@@ -993,21 +1055,22 @@
                        return -EFAULT;
                }
 
                /* set time of buffer */
                v.filltime = d->buffer_time[v.buffer];
-//             printk("Buffer %d time %d\n", v.buffer, 
(d->buffer_time[v.buffer]).tv_usec);
 
                /*
                 * Look ahead to see how many more buffers have been 
received
                 */
+               if (d->num_desc > 2) {
                i=0;
-               while (d->buffer_status[(v.buffer+1)%d->num_desc]==
+               while (d->buffer_status[(v.buffer+1)%(d->num_desc - 1)]==
                       VIDEO1394_BUFFER_READY) {
-                       v.buffer=(v.buffer+1)%d->num_desc;
+                       v.buffer=(v.buffer+1)%(d->num_desc - 1);
                        i++;
                }
+               }
                spin_unlock_irqrestore(&d->lock, flags);
 
                v.buffer=i;
                if (copy_to_user((void *)arg, &v, sizeof(v)))
                        return -EFAULT;
@@ -1018,19 +1081,21 @@
        case VIDEO1394_IOC_TALK_QUEUE_BUFFER:
        {
                struct video1394_wait v;
                struct video1394_queue_variable qv;
                struct dma_iso_ctx *d;
+               int next_prg;
 
                qv.packet_sizes = NULL;
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_TRANSMIT, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
-               if ((v.buffer<0) || (v.buffer>d->num_desc)) {
+               if ((v.buffer<0) || ((v.buffer>=d->num_desc-1))) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
                }
 
@@ -1053,10 +1118,13 @@
                        qv.packet_sizes = psizes;
                }
 
                spin_lock_irqsave(&d->lock,flags);
 
+               // last_buffer ist last_prg
+               next_prg = (d->last_buffer + 1) % d->num_desc;
+
                if (d->buffer_status[v.buffer]!=VIDEO1394_BUFFER_FREE) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d is already used",v.buffer);
                        spin_unlock_irqrestore(&d->lock,flags);
                        if (qv.packet_sizes)
@@ -1064,31 +1132,35 @@
                        return -EFAULT;
                }
 
                if (d->flags & VIDEO1394_VARIABLE_PACKET_SIZE) {
                        initialize_dma_it_prg_var_packet_queue(
-                               d, v.buffer, qv.packet_sizes,
+                  //                           d, v.buffer, qv.packet_
+                               d, next_prg, qv.packet_sizes,
                                ohci);
                }
 
                d->buffer_status[v.buffer]=VIDEO1394_BUFFER_QUEUED;
 
                if (d->last_buffer >= 0) {
                        d->it_prg[d->last_buffer]
                                [ d->last_used_cmd[d->last_buffer] 
].end.branchAddress = 
- cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer],
+ cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[next_prg],
                                                0) & 0xfffffff0) | 0x3);
 
                        d->it_prg[d->last_buffer]
                                [ d->last_used_cmd[d->last_buffer] 
].begin.branchAddress =
- cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer],
+ cpu_to_le32((dma_prog_region_offset_to_bus(&d->prg_reg[next_prg],
                                                0) & 0xfffffff0) | 0x3);
-                       d->next_buffer[d->last_buffer] = v.buffer;
+                       d->next_buffer[d->last_buffer] = next_prg;
                }
-               d->last_buffer = v.buffer;
+               d->last_buffer = next_prg;
+               reprogram_dma_it_prg(d, d->last_buffer, v.buffer, 
d->flags); 
                d->next_buffer[d->last_buffer] = -1;
 
+ 
+
 
d->it_prg[d->last_buffer][d->last_used_cmd[d->last_buffer]].end.branchAddress 
= 0;
 
                spin_unlock_irqrestore(&d->lock,flags);
 
                if (!(reg_read(ohci, d->ctrlSet) & 0x8000)) 
@@ -1097,11 +1169,11 @@
                               d->ctx);
                        put_timestamp(ohci, d, d->last_buffer);
 
                        /* Tell the controller where the first program is 
*/
                        reg_write(ohci, d->cmdPtr,
- dma_prog_region_offset_to_bus(&d->prg_reg[v.buffer], 0) | 0x3);
+ dma_prog_region_offset_to_bus(&d->prg_reg[next_prg], 0) | 0x3);
 
                        /* Run IT context */
                        reg_write(ohci, d->ctrlSet, 0x8000);
                }
                else {
@@ -1129,12 +1201,13 @@
 
                if (copy_from_user(&v, (void *)arg, sizeof(v)))
                        return -EFAULT;
 
                d = find_ctx(&ctx->context_list, OHCI_ISO_TRANSMIT, 
v.channel);
+               if (d == NULL) return -EFAULT;
 
-               if ((v.buffer<0) || (v.buffer>d->num_desc)) {
+               if ((v.buffer<0) || ((v.buffer>=d->num_desc-1))) {
                        PRINT(KERN_ERR, ohci->id, 
                              "Buffer %d out of range",v.buffer);
                        return -EFAULT;
                }
 
--=_alternative 0033C64AC1256FA4_=
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"


<br><font size=2 face="sans-serif">Hi,</font>
<br>
<br><font size=2 face="sans-serif">the following patch makes it possible
to use only a single buffer (instead of at least 3 for stable transmission)
when using video1394 driver. I've tested receiving</font>
<br><font size=2 face="sans-serif">images but I do not have hardware to
test sending images. &nbsp;Is anyone interessted in testing the sender
part?</font>
<br>
<br><font size=2 face="sans-serif">Greetings,</font>
<br>
<br><font size=2 face="sans-serif">Markus Tavenrath</font>
<br>
<br><font size=2 face="sans-serif">---- cut here ---</font>
<br><font size=2 face="sans-serif">diff -bBdNrw -U5 linux-2.4.29/drivers/ieee1394/video1394.c
linux-2.4.29-video1394/drivers/ieee1394/video1394.c</font>
<br><font size=2 face="sans-serif">--- linux-2.4.29/drivers/ieee1394/video1394.c
&nbsp; &nbsp; &nbsp; &nbsp;2004-08-08 01:26:04.000000000 +0200</font>
<br><font size=2 face="sans-serif">+++ linux-2.4.29-video1394/drivers/ieee1394/video1394.c
&nbsp; &nbsp; &nbsp; &nbsp;2005-02-10 10:02:32.000000000 +0100</font>
<br><font size=2 face="sans-serif">@@ -22,10 +22,17 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; with each open -- so release
won't kill all iso transfers */</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;/* Damien Douxchamps: Fix failure
when the number of DMA pages per frame is</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; one */</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+/* Markus Tavenrath &lt;speedygoo@speedygoo.de&gt;
: </font>
<br><font size=2 face="sans-serif">+ &nbsp; - added NULL-pointer checks
&nbsp;in video1394_ioctl</font>
<br><font size=2 face="sans-serif">+ &nbsp; - fixed checks for valid buffer-numbers
in video1394_icotl</font>
<br><font size=2 face="sans-serif">+ &nbsp; - changed the ways the dma
prg's are used, now it's possible to use</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; even a single buffer</font>
<br><font size=2 face="sans-serif">+*/</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/config.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/kernel.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/list.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/slab.h&gt;</font>
<br><font size=2 face="sans-serif">&nbsp;#include &lt;linux/interrupt.h&gt;</font>
<br><font size=2 face="sans-serif">@@ -98,10 +105,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;struct
dma_cmd **ir_prg;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;struct
it_dma_prg **it_prg;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;unsigned
int *buffer_status;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;unsigned
int *buffer_prg_assignment;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;struct
timeval *buffer_time; /* time when the buffer was received */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;unsigned
int *last_used_cmd; /* For ISO Transmit with </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;variable
sized packets only ! */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;int
ctrlClear;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;int
ctrlSet;</font>
<br><font size=2 face="sans-serif">@@ -133,10 +141,12 @@</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp;#ifdef DBGMSG</font>
<br><font size=2 face="sans-serif">&nbsp;#undef DBGMSG</font>
<br><font size=2 face="sans-serif">&nbsp;#endif</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+#define VIDEO1394_DEBUG</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp;#ifdef VIDEO1394_DEBUG</font>
<br><font size=2 face="sans-serif">&nbsp;#define DBGMSG(card, fmt, args...)
\</font>
<br><font size=2 face="sans-serif">&nbsp;printk(KERN_INFO &quot;video1394_%d:
&quot; fmt &quot;\n&quot; , card , ## args)</font>
<br><font size=2 face="sans-serif">&nbsp;#else</font>
<br><font size=2 face="sans-serif">&nbsp;#define DBGMSG(card, fmt, args...)</font>
<br><font size=2 face="sans-serif">@@ -181,10 +191,12 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;it_prg)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;kfree(d-&gt;it_prg);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;buffer_status)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;kfree(d-&gt;buffer_status);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;buffer_prg_assignment)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;kfree(d-&gt;buffer_prg_assignment);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;buffer_time)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;kfree(d-&gt;buffer_time);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;last_used_cmd)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;kfree(d-&gt;last_used_cmd);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;next_buffer)</font>
<br><font size=2 face="sans-serif">@@ -223,21 +235,22 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;init_waitqueue_head(&amp;d-&gt;waitq);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/*
Init the regions for easy cleanup */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;dma_region_init(&amp;d-&gt;dma);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;if
(dma_region_alloc(&amp;d-&gt;dma, d-&gt;num_desc * d-&gt;buf_size, ohci-&gt;dev,</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if
(dma_region_alloc(&amp;d-&gt;dma, (d-&gt;num_desc - 1) * d-&gt;buf_size,
ohci-&gt;dev,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; PCI_DMA_BIDIRECTIONAL)) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR, ohci-&gt;id, &quot;Failed
to allocate dma buffer&quot;);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;free_dma_iso_ctx(d);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;return NULL;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;if
(type == OHCI_ISO_RECEIVE)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if
(type == OHCI_ISO_RECEIVE) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ohci1394_init_iso_tasklet(&amp;d-&gt;iso_tasklet,
type,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp;wakeup_dma_ir_ctx,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp;(unsigned long) d);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;else</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ohci1394_init_iso_tasklet(&amp;d-&gt;iso_tasklet,
type,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp;wakeup_dma_it_ctx,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp;(unsigned long) d);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">@@ -335,10 +348,12 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status
= kmalloc(d-&gt;num_desc * sizeof(unsigned int),</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; GFP_KERNEL);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_prg_assignment
= kmalloc(d-&gt;num_desc * sizeof(unsigned int),</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; GFP_KERNEL);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_time
= kmalloc(d-&gt;num_desc * sizeof(struct timeval),</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; GFP_KERNEL);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;last_used_cmd
= kmalloc(d-&gt;num_desc * sizeof(unsigned int),</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; GFP_KERNEL);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;next_buffer
= kmalloc(d-&gt;num_desc * sizeof(int),</font>
<br><font size=2 face="sans-serif">@@ -347,10 +362,17 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;buffer_status == NULL) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR, ohci-&gt;id, &quot;Failed
to allocate buffer_status&quot;);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;free_dma_iso_ctx(d);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;return NULL;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;buffer_prg_assignment == NULL) {</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR, ohci-&gt;id, &quot;Failed
to allocate buffer_prg_assignment&quot;);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;free_dma_iso_ctx(d);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;return NULL;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d-&gt;buffer_time == NULL) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR, ohci-&gt;id, &quot;Failed
to allocate buffer_time&quot;);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;free_dma_iso_ctx(d);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;return NULL;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">@@ -363,10 +385,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR, ohci-&gt;id, &quot;Failed
to allocate next_buffer&quot;);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;free_dma_iso_ctx(d);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;return NULL;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;memset(d-&gt;buffer_status,
0, d-&gt;num_desc * sizeof(unsigned int));</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;memset(d-&gt;buffer_prg_assignment,
0, d-&gt;num_desc * sizeof(unsigned int));</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;memset(d-&gt;buffer_time,
0, d-&gt;num_desc * sizeof(struct timeval));</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;memset(d-&gt;last_used_cmd,
0, d-&gt;num_desc * sizeof(unsigned int));</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;memset(d-&gt;next_buffer,
-1, d-&gt;num_desc * sizeof(int));</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;spin_lock_init(&amp;d-&gt;lock);</font>
<br><font size=2 face="sans-serif">@@ -387,15 +410,28 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;for
(i = 2; i &lt; d-&gt;nb_cmd - 1; i++)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;ir_prg[n][i].status = cpu_to_le32(PAGE_SIZE);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;ir_prg[n][i].status
= cpu_to_le32(d-&gt;left_size);</font>
<br><font size=2 face="sans-serif">&nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+static void reprogram_dma_ir_prg(struct
dma_iso_ctx *d, int n, int buffer, int flags) {</font>
<br><font size=2 face="sans-serif">+ &nbsp;struct dma_cmd *ir_prg = d-&gt;ir_prg[n];</font>
<br><font size=2 face="sans-serif">+ &nbsp;unsigned long buf = (unsigned
long)d-&gt;dma.kvirt + buffer * d-&gt;buf_size;</font>
<br><font size=2 face="sans-serif">+ &nbsp;int i;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+ &nbsp;d-&gt;buffer_prg_assignment[n]
= buffer; // in untere funktion einsetzen?</font>
<br><font size=2 face="sans-serif">+ &nbsp;for (i=1;i&lt;d-&gt;nb_cmd-1;i++)
{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ir_prg[i].address = cpu_to_le32(dma_region_offset_to_bus(&amp;d-&gt;dma,</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;(buf+(i-1)*PAGE_SIZE) -</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;(unsigned long)d-&gt;dma.kvirt));</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">+}</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp;static void initialize_dma_ir_prg(struct
dma_iso_ctx *d, int n, int flags)</font>
<br><font size=2 face="sans-serif">&nbsp;{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;struct
dma_cmd *ir_prg = d-&gt;ir_prg[n];</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;struct
dma_prog_region *ir_reg = &amp;d-&gt;prg_reg[n];</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;unsigned
long buf = (unsigned long)d-&gt;dma.kvirt + n * d-&gt;buf_size;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;unsigned
long buf = (unsigned long)d-&gt;dma.kvirt + 0 * d-&gt;buf_size;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;int
i;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/*
the first descriptor will read only 4 bytes */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;ir_prg[0].control
= cpu_to_le32(DMA_CTL_INPUT_MORE | DMA_CTL_UPDATE |</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;DMA_CTL_BRANCH | 4);</font>
<br><font size=2 face="sans-serif">@@ -411,12 +447,14 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/*
if there is *not* only one DMA page per frame (hence, d-&gt;nb_cmd==2)
*/</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; if
(d-&gt;nb_cmd&gt;2) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;/* the second descriptor will read PAGE_SIZE-4
bytes */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ir_prg[1].control = cpu_to_le32(DMA_CTL_INPUT_MORE
| DMA_CTL_UPDATE |</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;DMA_CTL_BRANCH | (PAGE_SIZE-4));</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ir_prg[1].address = cpu_to_le32(dma_region_offset_to_bus(&amp;d-&gt;dma,
(buf + 4) -</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;(unsigned long)d-&gt;dma.kvirt));</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ir_prg[1].branchAddress = cpu_to_le32((dma_prog_region_offset_to_bus(ir_reg,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; 2 * sizeof(struct dma_cmd)) &amp; 0xfffffff0) | 0x1);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;for (i=2;i&lt;d-&gt;nb_cmd-1;i++) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;ir_prg[i].control
= cpu_to_le32(DMA_CTL_INPUT_MORE | DMA_CTL_UPDATE | </font>
<br><font size=2 face="sans-serif">@@ -434,10 +472,12 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ir_prg[i].control = cpu_to_le32(DMA_CTL_INPUT_MORE
| DMA_CTL_UPDATE | </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;DMA_CTL_IRQ | DMA_CTL_BRANCH | d-&gt;left_size);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ir_prg[i].address = cpu_to_le32(dma_region_offset_to_bus(&amp;d-&gt;dma,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;(buf+(i-1)*PAGE_SIZE) -</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;(unsigned long)d-&gt;dma.kvirt));</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ir_prg[i].branchAddress = 0;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;else
{ </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; /* only one DMA page is used. Read d-&gt;left_size
immediately and */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; /* generate an interrupt as this is also the last
page */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; ir_prg[1].control = cpu_to_le32(DMA_CTL_INPUT_MORE
| DMA_CTL_UPDATE | </font>
<br><font size=2 face="sans-serif">@@ -503,11 +543,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;spin_lock(&amp;d-&gt;lock);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;for
(i = 0; i &lt; d-&gt;num_desc; i++) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;ir_prg[i][d-&gt;nb_cmd-1].status
&amp; cpu_to_le32(0xFFFF0000)) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;reset_ir_status(d,
i);</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[i]
= VIDEO1394_BUFFER_READY;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[d-&gt;buffer_prg_assignment[i]]
= VIDEO1394_BUFFER_READY;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;do_gettimeofday(&amp;d-&gt;buffer_time[i]);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;spin_unlock(&amp;d-&gt;lock);</font>
<br><font size=2 face="sans-serif">@@ -580,20 +620,34 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;it_prg[i][d-&gt;last_used_cmd[i]].end.status
&amp; </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32(0xFFFF0000))
{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;int
next = d-&gt;next_buffer[i];</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;put_timestamp(ohci,
d, next);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;it_prg[i][d-&gt;last_used_cmd[i]].end.status
= 0;</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[i]
= VIDEO1394_BUFFER_READY;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[d-&gt;buffer_prg_assignment[i]]
= VIDEO1394_BUFFER_READY;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;spin_unlock(&amp;d-&gt;lock);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(waitqueue_active(&amp;d-&gt;waitq))</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;wake_up_interruptible(&amp;d-&gt;waitq);</font>
<br><font size=2 face="sans-serif">&nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+static void reprogram_dma_it_prg(struct
dma_iso_ctx &nbsp;*d, int n, int buffer, int sync_tag)</font>
<br><font size=2 face="sans-serif">+{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;struct
it_dma_prg *it_prg = d-&gt;it_prg[n];</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;unsigned
long buf = (unsigned long)d-&gt;dma.kvirt + buffer * d-&gt;buf_size;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;int
i;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_prg_assignment[n]
= buffer; // in untere funktion einsetzen?</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;for
(i=0;i&lt;d-&gt;nb_cmd;i++) {</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp;it_prg[i].end.address =</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32(dma_region_offset_to_bus(&amp;d-&gt;dma,
(buf+i*d-&gt;packet_size) -</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
(unsigned long)d-&gt;dma.kvirt));</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">+}</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp;static void initialize_dma_it_prg(struct
dma_iso_ctx *d, int n, int sync_tag)</font>
<br><font size=2 face="sans-serif">&nbsp;{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;struct
it_dma_prg *it_prg = d-&gt;it_prg[n];</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;struct
dma_prog_region *it_reg = &amp;d-&gt;prg_reg[n];</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;unsigned
long buf = (unsigned long)d-&gt;dma.kvirt + n * d-&gt;buf_size;</font>
<br><font size=2 face="sans-serif">@@ -779,11 +833,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (cmd == VIDEO1394_IOC_LISTEN_CHANNEL
|| cmd == VIDEO1394_LISTEN_CHANNEL) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d
= alloc_dma_iso_ctx(ohci, OHCI_ISO_RECEIVE,</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;v.nb_buffers, v.buf_size, </font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;v.nb_buffers + 1, v.buf_size, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;v.channel, 0);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d == NULL) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR, ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&quot;Couldn't
allocate ir context&quot;);</font>
<br><font size=2 face="sans-serif">@@ -800,11 +854,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;&quot;iso context %d listen on channel %d&quot;,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;d-&gt;ctx, v.channel);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;else {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d
= alloc_dma_iso_ctx(ohci, OHCI_ISO_TRANSMIT,</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;v.nb_buffers, v.buf_size, </font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;v.nb_buffers + 1, v.buf_size, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;v.channel, v.packet_size);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(d == NULL) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR, ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&quot;Couldn't
allocate it context&quot;);</font>
<br><font size=2 face="sans-serif">@@ -871,17 +925,19 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;case
VIDEO1394_LISTEN_QUEUE_BUFFER:</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;case
VIDEO1394_IOC_LISTEN_QUEUE_BUFFER:</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;struct video1394_wait v;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;struct dma_iso_ctx *d;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;int next_prg;</font>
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
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;=(d-&gt;num_desc
- 1))) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR,
ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;&quot;Buffer %d out of range&quot;,v.buffer);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">@@ -894,28 +950,30 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[v.buffer]=VIDEO1394_BUFFER_QUEUED;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;last_buffer&gt;=0)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;next_prg = (d-&gt;last_buffer + 1) %
d-&gt;num_desc;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;last_buffer&gt;=0) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;ir_prg[d-&gt;last_buffer][d-&gt;nb_cmd-1].branchAddress
=</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32((dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[v.buffer],
0)</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32((dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[next_prg],
0)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&amp;
0xfffffff0) | 0x1);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;last_buffer = v.buffer;</font>
<br><font size=2 face="sans-serif">-</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;last_buffer = next_prg;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;reprogram_dma_ir_prg(d, d-&gt;last_buffer,
v.buffer, d-&gt;flags); &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;ir_prg[d-&gt;last_buffer][d-&gt;nb_cmd-1].branchAddress
= 0;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;spin_unlock_irqrestore(&amp;d-&gt;lock,flags);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (!(reg_read(ohci, d-&gt;ctrlSet)
&amp; 0x8000)) </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;DBGMSG(ohci-&gt;id,
&quot;Starting iso DMA ctx=%d&quot;,d-&gt;ctx);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/*
Tell the controller where the first program is */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;reg_write(ohci,
d-&gt;cmdPtr,</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[v.buffer],
0) | 0x1);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp;dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[d-&gt;last_buffer],
0) | 0x1);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/*
Run IR context */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;reg_write(ohci,
d-&gt;ctrlSet, 0x8000);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;else {</font>
<br><font size=2 face="sans-serif">@@ -934,18 +992,19 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;case
VIDEO1394_IOC_LISTEN_WAIT_BUFFER:</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;case
VIDEO1394_IOC_LISTEN_POLL_BUFFER:</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;struct video1394_wait v;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;struct dma_iso_ctx *d;</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;int i;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;int i = 0;</font>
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
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;=(d-&gt;num_desc-1)))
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
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">@@ -964,11 +1023,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp;/* for polling, return error code EINTR */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp;spin_unlock_irqrestore(&amp;d-&gt;lock, flags);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp;return -EINTR;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">-#if 1</font>
<br><font size=2 face="sans-serif">+#if 0</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;while
(d-&gt;buffer_status[v.buffer]!=</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;VIDEO1394_BUFFER_READY) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;spin_unlock_irqrestore(&amp;d-&gt;lock,
flags);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;interruptible_sleep_on(&amp;d-&gt;waitq);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;spin_lock_irqsave(&amp;d-&gt;lock, flags);</font>
<br><font size=2 face="sans-serif">@@ -981,10 +1040,13 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(wait_event_interruptible(d-&gt;waitq, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; d-&gt;buffer_status[v.buffer]</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; == VIDEO1394_BUFFER_READY)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp;== -ERESTARTSYS)</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;return -EINTR;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[v.buffer]
= VIDEO1394_BUFFER_READY;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp;#endif</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[v.buffer]=VIDEO1394_BUFFER_FREE;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;break;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;default:</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR,
ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">@@ -993,21 +1055,22 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;/* set time of buffer */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;v.filltime = d-&gt;buffer_time[v.buffer];</font>
<br><font size=2 face="sans-serif">-// &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;printk(&quot;Buffer %d time %d\n&quot;,
v.buffer, (d-&gt;buffer_time[v.buffer]).tv_usec);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;/*</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; * Look ahead to see how many more buffers
have been received</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; */</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;num_desc &gt; 2) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;i=0;</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;while (d-&gt;buffer_status[(v.buffer+1)%d-&gt;num_desc]==</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;while (d-&gt;buffer_status[(v.buffer+1)%(d-&gt;num_desc
- 1)]==</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; VIDEO1394_BUFFER_READY)
{</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;v.buffer=(v.buffer+1)%d-&gt;num_desc;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;v.buffer=(v.buffer+1)%(d-&gt;num_desc
- 1);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;i++;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;spin_unlock_irqrestore(&amp;d-&gt;lock,
flags);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;v.buffer=i;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (copy_to_user((void *)arg, &amp;v,
sizeof(v)))</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">@@ -1018,19 +1081,21 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;case
VIDEO1394_IOC_TALK_QUEUE_BUFFER:</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;struct video1394_wait v;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;struct video1394_queue_variable qv;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;struct dma_iso_ctx *d;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;int next_prg;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;qv.packet_sizes = NULL;</font>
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
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || ((v.buffer&gt;=d-&gt;num_desc-1)))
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
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">@@ -1053,10 +1118,13 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;qv.packet_sizes
= psizes;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;spin_lock_irqsave(&amp;d-&gt;lock,flags);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;// last_buffer ist last_prg</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;next_prg = (d-&gt;last_buffer + 1) %
d-&gt;num_desc;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;buffer_status[v.buffer]!=VIDEO1394_BUFFER_FREE)
{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;PRINT(KERN_ERR,
ohci-&gt;id, </font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp;&quot;Buffer %d is already used&quot;,v.buffer);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;spin_unlock_irqrestore(&amp;d-&gt;lock,flags);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;if
(qv.packet_sizes)</font>
<br><font size=2 face="sans-serif">@@ -1064,31 +1132,35 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;return
-EFAULT;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;flags &amp; VIDEO1394_VARIABLE_PACKET_SIZE)
{</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;initialize_dma_it_prg_var_packet_queue(</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d, v.buffer, qv.packet_sizes,</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; // &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d, v.buffer, qv.packet_</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d, next_prg, qv.packet_sizes,</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;ohci);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;buffer_status[v.buffer]=VIDEO1394_BUFFER_QUEUED;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (d-&gt;last_buffer &gt;= 0) {</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;it_prg[d-&gt;last_buffer]</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;[ d-&gt;last_used_cmd[d-&gt;last_buffer]
].end.branchAddress = </font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32((dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[v.buffer],</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32((dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[next_prg],</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;0) &amp; 0xfffffff0) | 0x3);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;it_prg[d-&gt;last_buffer]</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;[ d-&gt;last_used_cmd[d-&gt;last_buffer]
].begin.branchAddress =</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32((dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[v.buffer],</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;cpu_to_le32((dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[next_prg],</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;0) &amp; 0xfffffff0) | 0x3);</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;next_buffer[d-&gt;last_buffer]
= v.buffer;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;d-&gt;next_buffer[d-&gt;last_buffer]
= next_prg;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;last_buffer = v.buffer;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;last_buffer = next_prg;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;reprogram_dma_it_prg(d, d-&gt;last_buffer,
v.buffer, d-&gt;flags); &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;next_buffer[d-&gt;last_buffer]
= -1;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;</font>
<br><font size=2 face="sans-serif">+</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;d-&gt;it_prg[d-&gt;last_buffer][d-&gt;last_used_cmd[d-&gt;last_buffer]].end.branchAddress
= 0;</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;spin_unlock_irqrestore(&amp;d-&gt;lock,flags);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if (!(reg_read(ohci, d-&gt;ctrlSet)
&amp; 0x8000)) </font>
<br><font size=2 face="sans-serif">@@ -1097,11 +1169,11 @@</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; d-&gt;ctx);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;put_timestamp(ohci,
d, d-&gt;last_buffer);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/*
Tell the controller where the first program is */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;reg_write(ohci,
d-&gt;cmdPtr,</font>
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[v.buffer],
0) | 0x3);</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;dma_prog_region_offset_to_bus(&amp;d-&gt;prg_reg[next_prg],
0) | 0x3);</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/*
Run IT context */</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;reg_write(ohci,
d-&gt;ctrlSet, 0x8000);</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;else {</font>
<br><font size=2 face="sans-serif">@@ -1129,12 +1201,13 @@</font>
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
<br><font size=2 face="sans-serif">- &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || (v.buffer&gt;d-&gt;num_desc))
{</font>
<br><font size=2 face="sans-serif">+ &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;if ((v.buffer&lt;0) || ((v.buffer&gt;=d-&gt;num_desc-1)))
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
<br><font size=2 face="sans-serif">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
&nbsp; &nbsp; &nbsp; &nbsp;}</font>
<br><font size=2 face="sans-serif">&nbsp;</font>
--=_alternative 0033C64AC1256FA4_=--



