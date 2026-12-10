defmodule Temporal.Api.Stream.V1.WorkflowTaskAttempt do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.WorkflowTaskAttempt",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :started_event_id, 1, type: :int64, json_name: "startedEventId"
  field :attempt, 2, type: :int32
  field :started_time, 3, type: Google.Protobuf.Timestamp, json_name: "startedTime"
end

defmodule Temporal.Api.Stream.V1.LocalActivityAttempt do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.LocalActivityAttempt",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :task, 1, type: Temporal.Api.Stream.V1.WorkflowTaskAttempt
  field :attempt, 2, type: :int32
end

defmodule Temporal.Api.Stream.V1.ActivityAttempt do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.ActivityAttempt",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :attempt_scheduled_time, 1,
    type: Google.Protobuf.Timestamp,
    json_name: "attemptScheduledTime"

  field :attempt, 2, type: :int32
end

defmodule Temporal.Api.Stream.V1.WorkflowProducer do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.WorkflowProducer",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :namespace, 1, type: :string
  field :workflow_id, 2, type: :string, json_name: "workflowId"
  field :run_id, 3, type: :string, json_name: "runId"
  field :workflow_task_id, 4, type: :int64, json_name: "workflowTaskId"
  field :attempt, 5, type: Temporal.Api.Stream.V1.WorkflowTaskAttempt
end

defmodule Temporal.Api.Stream.V1.LocalActivityProducer do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.LocalActivityProducer",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :namespace, 1, type: :string
  field :workflow_id, 2, type: :string, json_name: "workflowId"
  field :run_id, 3, type: :string, json_name: "runId"
  field :activity_id, 5, type: :string, json_name: "activityId"
  field :attempt, 6, type: Temporal.Api.Stream.V1.LocalActivityAttempt
  field :seq, 7, type: :uint32
end

defmodule Temporal.Api.Stream.V1.WorkflowActivityProducer do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.WorkflowActivityProducer",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :namespace, 1, type: :string
  field :workflow_id, 2, type: :string, json_name: "workflowId"
  field :run_id, 3, type: :string, json_name: "runId"
  field :activity_id, 4, type: :string, json_name: "activityId"
  field :scheduled_event_id, 5, type: :int64, json_name: "scheduledEventId"
  field :attempt, 6, type: Temporal.Api.Stream.V1.ActivityAttempt
end

defmodule Temporal.Api.Stream.V1.StandaloneActivityProducer do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.StandaloneActivityProducer",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :namespace, 1, type: :string
  field :activity_id, 2, type: :string, json_name: "activityId"
  field :run_id, 3, type: :string, json_name: "runId"
  field :attempt, 4, type: Temporal.Api.Stream.V1.ActivityAttempt
end

defmodule Temporal.Api.Stream.V1.ClientProducer do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.ClientProducer",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :namespace, 1, type: :string
  field :id, 2, type: :string
end

defmodule Temporal.Api.Stream.V1.Producer do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.Producer",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  oneof :kind, 0

  field :workflow, 1, type: Temporal.Api.Stream.V1.WorkflowProducer, oneof: 0

  field :local_activity, 2,
    type: Temporal.Api.Stream.V1.LocalActivityProducer,
    json_name: "localActivity",
    oneof: 0

  field :workflow_activity, 3,
    type: Temporal.Api.Stream.V1.WorkflowActivityProducer,
    json_name: "workflowActivity",
    oneof: 0

  field :standalone_activity, 4,
    type: Temporal.Api.Stream.V1.StandaloneActivityProducer,
    json_name: "standaloneActivity",
    oneof: 0

  field :client, 5, type: Temporal.Api.Stream.V1.ClientProducer, oneof: 0
end

defmodule Temporal.Api.Stream.V1.AppendRecord do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.AppendRecord",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :body, 1, type: Temporal.Api.Common.V1.Payload
end

defmodule Temporal.Api.Stream.V1.StreamRecord do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.StreamRecord",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :producer, 1, type: Temporal.Api.Stream.V1.Producer
  field :body, 2, type: Temporal.Api.Common.V1.Payload
  field :offset, 3, type: :bytes
end

defmodule Temporal.Api.Stream.V1.StreamErrorDetails do
  @moduledoc false

  use Protobuf,
    full_name: "temporal.api.stream.v1.StreamErrorDetails",
    protoc_gen_elixir_version: "0.16.1",
    syntax: :proto3

  field :reason, 1, type: Temporal.Api.Enums.V1.StreamErrorReason, enum: true
end
