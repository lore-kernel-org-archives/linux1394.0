From: a.neundorf-work@gmx.net
MIME-Version: 1.0
Subject: arm inconsistency ?
Message-ID: <6737.1053071523@www34.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 16 00:53:08 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
I noticed the following: 
 
typedef int (*arm_tag_handler_t)(raw1394handle_t handle, unsigned long 
arm_tag, byte_t request_type, unsigned int requested_length, void *data); 
 
but 
 
int raw1394_arm_register(struct raw1394_handle *handle, nodeaddr_t start, 
size_t length, byte_t *initial_value, octlet_t arm_tag, arm_options_t 
access_rights, arm_options_t notification_options, arm_options_t 
client_transactions); 
 
i.e. the register function takes octlet_t arm_tag, but the handler only gets

unsigned long arm_tag. 
Shouldn't both be of the same type ? 
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




