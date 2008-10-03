Date: Fri, 3 Oct 2008 11:19:09 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] add a client_list_lock
Message-ID: <20081003151904.GA5989@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


 fw-cdev.c   |   13 ++++++-------
 fw-device.c |    1 +
 fw-device.h |    2 ++
 3 files changed, 9 insertions(+), 7 deletions(-)

--

This adds a client_list_lock, which only protects the device's
client_list, so that future versions of the driver can call code that
takes the card->lock while holding the client_list_lock.  Adding this
lock is much simpler than adding __ versions of all the functions that
the future version may need.  The one ordering issue is to make sure
code never takes the client_list_lock with card->lock held.  Since
client_list_lock is only used in three places, that isn't hard.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

diff -upr linux-2.6.26.noarch/drivers/firewire/fw-cdev.c client-list-lock/drivers/firewire/fw-cdev.c
--- linux-2.6.26.noarch/drivers/firewire/fw-cdev.c	2008-09-22 14:56:02.000000000 -0400
+++ client-list-lock/drivers/firewire/fw-cdev.c	2008-10-02 11:54:37.000000000 -0400
@@ -132,9 +132,9 @@ static int fw_device_op_open(struct inod
 
 	file->private_data = client;
 
-	spin_lock_irqsave(&device->card->lock, flags);
+	spin_lock_irqsave(&device->client_list_lock, flags);
 	list_add_tail(&client->link, &device->client_list);
-	spin_unlock_irqrestore(&device->card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
 
 	return 0;
 }
@@ -226,16 +226,15 @@ static void
 for_each_client(struct fw_device *device,
 		void (*callback)(struct client *client))
 {
-	struct fw_card *card = device->card;
 	struct client *c;
 	unsigned long flags;
 
-	spin_lock_irqsave(&card->lock, flags);
+	spin_lock_irqsave(&device->client_list_lock, flags);
 
 	list_for_each_entry(c, &device->client_list, link)
 		callback(c);
 
-	spin_unlock_irqrestore(&card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
 }
 
 static void
@@ -1009,9 +1008,9 @@ static int fw_device_op_release(struct i
 	list_for_each_entry_safe(e, next_e, &client->event_list, link)
 		kfree(e);
 
-	spin_lock_irqsave(&client->device->card->lock, flags);
+	spin_lock_irqsave(&client->device->client_list_lock, flags);
 	list_del(&client->link);
-	spin_unlock_irqrestore(&client->device->card->lock, flags);
+	spin_unlock_irqrestore(&client->device->client_list_lock, flags);
 
 	fw_device_put(client->device);
 	kfree(client);
diff -upr linux-2.6.26.noarch/drivers/firewire/fw-device.c client-list-lock/drivers/firewire/fw-device.c
--- linux-2.6.26.noarch/drivers/firewire/fw-device.c	2008-09-22 14:56:46.000000000 -0400
+++ client-list-lock/drivers/firewire/fw-device.c	2008-10-02 11:55:52.000000000 -0400
@@ -925,6 +925,7 @@ void fw_node_event(struct fw_card *card,
 		device->node = fw_node_get(node);
 		device->node_id = node->node_id;
 		device->generation = card->generation;
+		spin_lock_init(&device->client_list_lock);
 		INIT_LIST_HEAD(&device->client_list);
 
 		/*
diff -upr linux-2.6.26.noarch/drivers/firewire/fw-device.h client-list-lock/drivers/firewire/fw-device.h
--- linux-2.6.26.noarch/drivers/firewire/fw-device.h	2008-09-22 14:56:02.000000000 -0400
+++ client-list-lock/drivers/firewire/fw-device.h	2008-10-02 11:57:37.000000000 -0400
@@ -62,6 +62,8 @@ struct fw_device {
 	bool cmc;
 	struct fw_card *card;
 	struct device device;
+	/* to prevent deadlocks, never take this lock with card->lock held */
+	spinlock_t client_list_lock;
 	struct list_head client_list;
 	u32 *config_rom;
 	size_t config_rom_length;



