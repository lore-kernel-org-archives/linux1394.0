From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <200403251602.18639.alois.flamme@gmx.de>
Subject: Re: errorcode after asynchronous transmission
Message-ID: <18368.1080287195@www11.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 23:47:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

> Thank you for the concrete response ;-) I've written some lines in  C just

> to  
> check if there is some error in my kylix code. But there's always the same

> errorcode. Here is the example 
>  
> void taghandler(raw1394handle_t handle, unsigned long tag, 
>                              raw1394_errcode_t err){ 
>   printf("Tag: %u\nErrCode: %u\nErrNo:  
> %u\n",tag,err,raw1394_errcode_to_errno(err)); 
>  
> } 
>    
>  
> void main(){ 
>    
... 
>     raw1394_set_tag_handler(handle,taghandler); 
 
Which version of libraw1394 do you use ? 
The current  api looks like this: 
/* Set the handler that will be called when an async read/write/lock 
arm_request 
 * arrived. The default action is to call the arm_callback in the  
 * raw1394_arm_reqhandle pointed to by arm_tag.  Returns old handler. 
 */ 
typedef int (*arm_tag_handler_t)(raw1394handle_t handle, unsigned long 
    arm_tag, byte_t request_type, unsigned int requested_length,  void
*data);  
 
arm_tag_handler_t raw1394_set_arm_tag_handler(raw1394handle_t handle, 
                                      arm_tag_handler_t new_h); 
 
So maybe you just didn't get the type of the handler function right ? 
 
Bye 
Alex 
 

-- 
+++ NEU bei GMX und erstmalig in Deutschland: TÜV-geprüfter Virenschutz +++
100% Virenerkennung nach Wildlist. Infos: http://www.gmx.net/virenschutz




