From: Carlos Vrancken <cvranck1@utmem.edu>
Subject: Memory leak?
Message-id: <1053109596.10519.31.camel@vce>
MIME-version: 1.0
Content-type: multipart/alternative;
 boundary="Boundary_(ID_jQj1j+otZKs5EMcIt7LVFw)"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 16 11:27:07 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--Boundary_(ID_jQj1j+otZKs5EMcIt7LVFw)
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi everybody.
I'm a newbie trying to use libdc1394 to acquire images from a
ImagingSource camera.

I reproduced the "grab_gray_image" example, and it works, but it's very
slow because it doesn't use video1394 DMA access (am I right?). So I'm
trying to do the same but using DMA.

The code seems to work, but after a few seconds it stops with an
"segmentation fault" error (right after my hard disk starts running like
crazy). My opinion is that I have a memory leak somewhere, but I can't
figure it out where it is. Maybe is something else.

Here is the pseudo-code of my program:


INITIALIZATION
 - create_handle
 - dma_setup_capture
 - start_iso_transmission
 
LOOP
 - dma_single_capture
 - memcpy(Input, camera.capturebuffer, camera.buffer_size);
 - dma_done_with_buffer
 - Show image

CLEANUP
 - stop_iso_transmission
 - dma_release_camera
 - destroy_handle



Is this the right way to use the DMA capture functions?


Thanks,

Carlos

-- 
Carlos Vrancken <cvrancken@utmem.edu>

--Boundary_(ID_jQj1j+otZKs5EMcIt7LVFw)
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 TRANSITIONAL//EN">
<HTML>
<HEAD>
  <META HTTP-EQUIV="Content-Type" CONTENT="text/html; CHARSET=UTF-8">
  <META NAME="GENERATOR" CONTENT="GtkHTML/1.1.5">
</HEAD>
<BODY>
Hi everybody.<BR>
I'm a newbie trying to use libdc1394 to acquire images from a ImagingSource camera.<BR>
<BR>
I reproduced the &quot;grab_gray_image&quot; example, and it works, but it's very slow because it doesn't use video1394 DMA access (am I right?). So I'm trying to do the same but using DMA.<BR>
<BR>
The code seems to work, but after a few seconds it stops with an &quot;segmentation fault&quot; error (right after my hard disk starts running like crazy). My opinion is that I have a memory leak somewhere, but I can't figure it out where it is. Maybe is something else.<BR>
<BR>
Here is the pseudo-code of my program:<BR>
<BR>
<BR>
INITIALIZATION<BR>
 - create_handle<BR>
 - dma_setup_capture<BR>
 - start_iso_transmission<BR>
 <BR>
LOOP<BR>
 - dma_single_capture<BR>
 - memcpy(Input, camera.capturebuffer, camera.buffer_size);<BR>
 - dma_done_with_buffer<BR>
 - Show image<BR>
<BR>
CLEANUP<BR>
 - stop_iso_transmission<BR>
 - dma_release_camera<BR>
 - destroy_handle<BR>
<BR>
<BR>
<BR>
Is this the right way to use the DMA capture functions?<BR>
<BR>
<BR>
Thanks,<BR>
<BR>
Carlos<BR>
<BR>
<TABLE CELLSPACING="0" CELLPADDING="0" WIDTH="100%">
<TR>
<TD>
-- <BR>
Carlos Vrancken &lt;<A HREF="mailto:cvrancken@utmem.edu">cvrancken@utmem.edu</A>&gt;
</TD>
</TR>
</TABLE>

</BODY>
</HTML>

--Boundary_(ID_jQj1j+otZKs5EMcIt7LVFw)--



