Message-ID: <41663980.7020403@mpifr-bonn.mpg.de>
From: eddy <en@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Subject: Re: How to have a timeout of loop_iterate?
References: <1618.10.0.0.66.1097181655.squirrel@10.0.0.66>
In-Reply-To: <1618.10.0.0.66.1097181655.squirrel@10.0.0.66>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct  8 00:02:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brian Wagener <brian@forceconstant.com>
Cc: linux1394-devel@lists.sourceforge.net

Brian Wagener schrieb:
> I see in the docs for .9 that there was a loop_iterate_timeout, but it is
> not there anymore.  If it was removed, how can I achive this
> functionality?  I need it because I am using ARM to read data recevied
> from another firewire node which requires me to call loop_iterate
> continuously so I can be notified when something is written.  But without
> a timeout I cannot quit the application because loop_iterate will always
> be blocking.
> Thanks,
> brian

Hi Brian,

this is the code I'm using.

eddy



bool LoopIterate(unsigned int timeout)
         {
         int rv,fd;
         fd_set rfds;
         struct timeval tv;
         fd = raw1394_get_fd(handle);
         FD_ZERO(&rfds);
         FD_SET(fd,&rfds);
         tv.tv_usec = timeout;
         tv.tv_sec = 0;
         errno = 0;
         rv = select(fd+1,&rfds,NULL,NULL,&tv);
         if(rv==0)
                 {
                 return(false);
                 // Return on timeout.
                 }
         if(FD_ISSET(fd,&rfds))
                 {
                 raw1394_loop_iterate(handle);
                 return(true); 

                 // Return on event.
                 }
         if(rv<0) EXCLOG_ERROR("Select failed.");
         return(false); 

         // Return on error.
         }



