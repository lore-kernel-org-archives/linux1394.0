Message-ID: <3FB93D2B.2060705@irl.cri.nz>
From: Johann Schoonees <j.schoonees@irl.cri.nz>
MIME-Version: 1.0
Subject: Re: Fun with libdc1394-0.9.1
References: <3FB45BCF.1020902@irl.cri.nz> <1069059854.400.46.camel@spiff>
In-Reply-To: <1069059854.400.46.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 17 13:28:26 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

Hi Damien

Thanks for your comments.

Damien Douxchamps wrote:
>>========================================================
>>
>>dc1394_query_format7_color_id() and dc1394_query_format7_color() both seem to 
 >>return one of the sequentially enumerated Format 7 colour coding IDs
 >>COLOR_FORMAT7_... defined in dc1394_control.h.  But the definition 
of the
 >>COLOR_CODING_INQ register in the 1394TA DCAM spec 1.20 says that it 
is a bitfield
 >>giving all the colour codings the camera is capable of, not a 
coding ID.  I am sure
 >>how to interpret the value returned by 
dc1394_query_format7_color().  On my Basler
 >>602f camera (which transmits mono 8-bit frames) I get 0x80000000.
> 
> 
> dc1394_query_format7_color_coding_id returns the coding ID + COLOR_FORMAT7_MIN,
> which fits the coding IDs defined in the .h. That is because offset 0x010h is not
> bit-wise but contains one 8bit number.
> 
> The second function (dc1394_query_format7_color_coding) returns the
> content of the the offset 0x014h and is used to get the camera
> capabilities. There was a harmless but misleading bug in the function
> (line 802 is crap), which is now corrected.
> 
> 0x80000000 is 1000...00 in binary. The only format supported by your
> camera is the one corresponding to the first bit of the quadlet, which
> is MONO_8. If you read 0x010h, you should get 320 (COLOR_FORMAT7_MONO8).

Sorry, yes, I meant the second function 
dc1394_query_format7_color_coding().  Just before returning, that 
function says value+=COLOR_FORMAT7_MIN.  That made me think that it 
returned one of the 7 numbers from COLOR_FORMAT7_MONO8 to 
COLOR_FORMAT7_RGB16 which may have been a bug.  I was actually 
surprised to see the 0x8000000 which makes perfect sense for my camera 
as a bitfield.  I at first tried to subtract COLOR_FORMAT7_MIN from 
the returned value, which didn't work.  I am obviously too 
suspicious... :-)

>>========================================================
>>
>>There seems to be no way of polling video1394 via libdc1394 to see if a frame 
 >>has been received.  Calls to dc1394_dma_multi_capture() risk blocking
 >>indefinitely on the VIDEO1394_LISTEN_WAIT_BUFFER ioctl call if 
ISO_EN is off
 >>or an external trigger signal does not arrive.  It would be nice to 
be able
 >>to ask dc1394_dma_multi_capture() to send a 
VIDEO1394_LISTEN_POLL_BUFFER
 >>command instead on the ioctl call.
>>
>>========================================================
>>
>>In dc1394_dma_multi_capture(), the filltime is not available for any frames 
 >>copied into dma_extra_buffer (when drop_frames==0).
>>
>>========================================================
>>
>>In dc1394_dma_multi_capture(), the filltime does not always refer to the 
 >>frame returned in capture_buffer when drop_frames!=0.
>>
>>========================================================
>>
>>In dc1394_dma_multi_capture(), it is not possible to find out by how many 
 >>frames we are behind in the dma ring buffer without copying the 
extra frames
 >>into dma_extra_buffer (with drop_frames==0) and losing their filltimes.
>>
>>========================================================
>>
>>In dc1394_dma_multi_capture(), it is not possible to find out how many frames 
 >>were dropped from the dma ring buffer when drop_frames!=0.
>>
>>========================================================
>>
>>A segfault is caused in dc1394_dma_multi_capture() if drop_frames is changed 
 >>from 1 to 0 after setup, because dma_extra_buffer is a null pointer in
 >>memcpy().
>>
>>========================================================
> 
> 
> Dan, could you please have a look at these issues when you have some
> time?

I am currently using a messy replacement for 
dc1394_dma_multi_capture() which I'll share with you for what it's 
worth.  It fixes most of the issues above but I don't much like it - 
the developers will be able to offer a much better solution by 
expanding the dc1394_cameracapture structure and adding a dedicated 
new function for polling.

========================================================

/****** dc1394_dma_multi_capture_extension ****************************/

/* This is an extension of dc1394_dma_multi_capture(), which captures a
  frame from each of the cameras passed in cams.  After you are finished
  with the frame, you must return the buffer to the pool by calling
  dc1394_dma_done_with_buffer.

  It is impossible with dc1394_dma_multi_capture() to poll video1394 for
  a pending frame, or to simultaneously have filltimes for every frame
  and find out by how many frames we are behind.  The extension is done
  by overloading the values of drop_frames in the dc1394_cameracapture
  structure and allowing it to return values, hopefully breaking a
  minimum of existing code.

  The drop_frames flag can now have 8 possible values from 0 to 7 when
  dc1394_dma_multi_capture_extension() is called.  The bit flags
  CAM_DROP, CAM_REPORT and CAM_POLL can be used to build the input value
  of drop_frames.  The drop_frame values 0 and 1 result in the same
  function behaviour as the original dc1394_dma_multi_capture():

  drop_frames==0 (!(CAM_DROP | CAM_REPORT)) causes extra buffers to be
  copied to dma_extra_buffer and dma_extra_count to be updated.  The
  value of drop_frames is left unchanged at 0.  The value of filltime is
  inaccurate for this setting of drop_frames.

  drop_frames==1 (CAM_DROP) causes extra buffers to be flushed.  The
  value of drop_frames is left unchanged at 1.

  drop_frames==2 (CAM_REPORT) causes neither of the above to happen:
  extra buffers are neither copied nor flushed.  Instead drop_frames is
  set to the number of buffers by which we are behind in the dma ring
  buffer.  drop_frames has to be reset to one of the 8 valid input values
  before the next capture call.

  drop_frames==3 (CAM_DROP | CAM_REPORT) is the sames as drop_frames==1
  except that the returned value of drop_frames is set to the number of
  buffers dropped from the dma ring buffer.  drop_frames has to be reset
  to one of the 8 valid input values before the next capture call.

  The drop_frames input values 4, 5, 6 and 7 (CAM_POLL) correspond to the
  same function behaviour as values 0, 1, 2 and 3 respectively.  The only
  difference is that now the function does not wait for a new frame.  If
  a frame is available a pointer to it is returned as usual in
  capture_buffer, otherwise the function returns successfully but with
  capture_buffer set to the null pointer.

  The input value of drop_frames can be freely changed between the 8
  valid values at any time.
*/

#define DC1394_CAPTURE_DROP   0x1
#define DC1394_CAPTURE_REPORT 0x2
#define DC1394_CAPTURE_POLL   0x4

int dc1394_dma_multi_capture_extension(dc1394_cameracapture *cams,
				       int num)
{
     struct video1394_wait vwait;
     int i;
     int cb;
     int j;
     int ioctl_retval;
     int extra_buf;

     for (i= 0; i < num; i++)
     {
         cb = (cams[i].dma_last_buffer + 1) % cams[i].num_dma_buffers;
	cams[i].dma_last_buffer = cb;

	if (cams[i].dma_extra_count == 0)
	{
	    vwait.channel = cams[i].channel;
	    vwait.buffer = cb;
	
	    if ((cams[i].drop_frames & DC1394_CAPTURE_POLL) == 0)
	    { 	/* Wait. */
		ioctl_retval = ioctl(cams[i].dma_fd,
				     VIDEO1394_LISTEN_WAIT_BUFFER,
				     &vwait);
		if (ioctl_retval != 0)  return DC1394_FAILURE;
	    }
	    else
	    { 	/* Poll. */
		ioctl_retval = ioctl(cams[i].dma_fd,
				     VIDEO1394_LISTEN_POLL_BUFFER,
				     &vwait);
		if (ioctl_retval == -EINTR)
		{ 	/* Buffer not yet ready.*/
		    cams[i].capture_buffer = NULL;
		    cams[i].dma_last_buffer--; 	/* Undo.*/
		    return DC1394_SUCCESS;
		}
		if (ioctl_retval != 0)  return DC1394_FAILURE;
	    }

	    if ((cams[i].drop_frames & (DC1394_CAPTURE_DROP | 
DC1394_CAPTURE_REPORT)) == 0)
	    { 	/* drop_frames == 0 or 4.*/
		cams[i].filltime = vwait.filltime;

                 /* point to the next buffer in the dma ringbuffer */
		cams[i].capture_buffer= (int*)(cams[i].dma_ring_buffer +
					       cams[i].dma_last_buffer *
					       cams[i].dma_frame_size);
		
		if (cams[i].dma_extra_buffer == NULL)
		    cams[i].dma_extra_buffer = (unsigned char *)
			malloc(cams[i].dma_buffer_size*
			       sizeof(unsigned char));
		
		/* get the number of buffers by which we are behind */
		cams[i].dma_extra_count = vwait.buffer;
		
		/* copy the extra frames into internal buffer */
		for (j = cams[i].dma_extra_count-1; j >= 0; j--)
		{
		    cb = (cb+1) % cams[i].num_dma_buffers;
		    memcpy((cams[i].dma_extra_buffer +
			    j*cams[i].dma_frame_size),
			   (cams[i].dma_ring_buffer +
			    cb*cams[i].dma_frame_size),
			   cams[i].dma_frame_size );
		}
	    }

	    if ((cams[i].drop_frames & DC1394_CAPTURE_DROP) != 0)
	    { 	/* drop_frames == 1 or 3 or 5 or 7.*/
		extra_buf = vwait.buffer;
		if (extra_buf > 0)
		{
		    for (j = 0; j < extra_buf; j++)
		    {
			vwait.buffer =
			    (cb + j) % cams[i].num_dma_buffers;
			ioctl_retval =
			    ioctl(cams[i].dma_fd,
				  VIDEO1394_LISTEN_QUEUE_BUFFER,
				  &vwait);
			if (ioctl_retval != 0)  return DC1394_FAILURE;
		    }
		    cams[i].dma_last_buffer =
			(cb + extra_buf) % cams[i].num_dma_buffers;

		    /* Get the corresponding filltime: */
		    vwait.buffer = cams[i].dma_last_buffer;
		    ioctl_retval = ioctl(cams[i].dma_fd,
					 VIDEO1394_LISTEN_POLL_BUFFER,
					 &vwait);
		    if (ioctl_retval != 0)  return DC1394_FAILURE;
		}

		cams[i].filltime = vwait.filltime;
		
		cams[i].capture_buffer =
		    (int*)(cams[i].dma_ring_buffer +
			   cams[i].dma_last_buffer *
			   cams[i].dma_frame_size);
	    }

	    if ((cams[i].drop_frames & DC1394_CAPTURE_REPORT) != 0)
	    { 	/* drop_frames == 2 or 3 or 6 or 7.*/
		cams[i].drop_frames = vwait.buffer;
	    }
	}
	else
	{
             /* point to an internal extra buffer */
	    /* Note that filltime is now invalid.*/
             cams[i].capture_buffer = (int*)(cams[i].dma_extra_buffer +
                                             (cams[i].dma_extra_count-1)*
                                             cams[i].dma_frame_size);
	    cams[i].dma_extra_count--;
         }
     }
     return DC1394_SUCCESS;
}

========================================================

-- 
^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^v^
Johann Schoonees                         Imaging & Sensing Team
Industrial Research Limited, PO Box 2225, Auckland, New Zealand
Phone +64 9 9203679 Fax +64 9 3028106 http://www.is.irl.cri.nz/




